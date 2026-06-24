packer {

  required_plugins {

    amazon = {
      source  = "github.com/hashicorp/amazon"
      version = ">= 1.2.0"
    }

    azure = {
      source  = "github.com/hashicorp/azure"
      version = ">= 2.0.0"
    }

  }

}

###############################################################################
# AWS BUILDER
###############################################################################

source "amazon-ebs" "ubuntu-node-nginx" {

  region = var.aws_region

  associate_public_ip_address = true

  ssh_interface = "public_ip"

  subnet_id = "subnet-0113e2cb5ca38a3d6"

  security_group_id = "sg-0f5c0b7cf5f1ed348"

  source_ami_filter {

    filters = {

      name                = "ubuntu/images/hvm-ssd/ubuntu-focal-20.04-amd64-server-*"
      root-device-type    = "ebs"
      virtualization-type = "hvm"

    }

    owners      = ["099720109477"]

    most_recent = true

  }

  instance_type = "t3.micro"

  ssh_username = "ubuntu"

  ami_name = "node-nginx-template-${formatdate("YYYYMMDD-hhmmss", timestamp())}"

}

###############################################################################
# AZURE BUILDER
###############################################################################

source "azure-arm" "ubuntu-node-nginx-azure" {

  client_id       = var.client_id
  client_secret   = var.client_secret

  subscription_id = var.subscription_id
  tenant_id       = var.tenant_id

  managed_image_name = "node-nginx-image-${formatdate("YYYYMMDD-hhmmss", timestamp())}"

  managed_image_resource_group_name = "packer-rg"

  location = var.azure_location

  os_type = "Linux"

  image_publisher = "Canonical"
  image_offer     = "ubuntu-24_04-lts"
  image_sku       = "server"

  vm_size = "Standard_B2ats_v2"
  async_resourcegroup_delete = false

}

###############################################################################
# BUILD
###############################################################################

build {

  sources = [
    "source.amazon-ebs.ubuntu-node-nginx",
    "source.azure-arm.ubuntu-node-nginx-azure"
  ]

  provisioner "shell" {
    script = "scripts/base.sh"
  }

  provisioner "shell" {
    script = "scripts/node.sh"
  }

  provisioner "shell" {
    script = "scripts/nginx.sh"
  }

  provisioner "shell" {
    script = "scripts/app.sh"
  }

  provisioner "file" {

    source      = "app/app.js"

    destination = "/tmp/app.js"

  }

  provisioner "shell" {

    inline = [

      "sudo mkdir -p /opt/nodeapp",

      "sudo mv /tmp/app.js /opt/nodeapp/app.js",

      "sudo chmod 755 /opt/nodeapp/app.js"

    ]

  }

  provisioner "shell" {
    script = "scripts/systemd.sh"
  }

}
