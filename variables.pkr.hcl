variable "aws_region" {
  type    = string
  default = "us-west-1"
}

variable "client_id" {
  type = string
}

variable "client_secret" {
  type      = string
  sensitive = true
}

variable "subscription_id" {
  type = string
}

variable "tenant_id" {
  type = string
}

variable "azure_location" {
  type    = string
  default = "mexicocentral"
}
