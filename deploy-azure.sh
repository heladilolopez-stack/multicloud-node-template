#!/bin/bash

set -e


TIMESTAMP=$(date +%Y%m%d-%H%M%S)

VM_NAME="node-server-$TIMESTAMP"


echo "================================="
echo "Construyendo imagen Azure con Packer"
echo "================================="


packer build \
  -only=azure-arm.ubuntu-node-nginx-azure \
  .



echo ""
echo "================================="
echo "Obteniendo última imagen"
echo "================================="


IMAGE_ID=$(az image list \
  --resource-group packer-rg \
  --query "sort_by(@,&name)[-1].id" \
  --output tsv)


echo "Imagen:"
echo "$IMAGE_ID"



echo ""
echo "================================="
echo "Creando Resource Group"
echo "================================="


az group create \
  --name app-rg \
  --location mexicocentral \
  --output none



echo ""
echo "================================="
echo "Creando VM $VM_NAME"
echo "================================="


az vm create \
  --resource-group app-rg \
  --name "$VM_NAME" \
  --image "$IMAGE_ID" \
  --size Standard_B2ats_v2 \
  --admin-username azureuser \
  --generate-ssh-keys \
  --public-ip-sku Standard



echo ""
echo "================================="
echo "Abriendo puertos"
echo "================================="


# SSH
az vm open-port \
  --resource-group app-rg \
  --name "$VM_NAME" \
  --port 22 \
  --priority 1001



# HTTP
az vm open-port \
  --resource-group app-rg \
  --name "$VM_NAME" \
  --port 80 \
  --priority 1002



echo ""
echo "================================="
echo "Obteniendo IP pública"
echo "================================="


PUBLIC_IP=$(az vm show \
  --resource-group app-rg \
  --name "$VM_NAME" \
  --show-details \
  --query publicIps \
  --output tsv)



echo ""
echo "================================="
echo "DEPLOY AZURE COMPLETO"
echo "================================="
echo "VM: $VM_NAME"
echo "IP: $PUBLIC_IP"
echo "URL: http://$PUBLIC_IP"
echo "SSH: ssh azureuser@$PUBLIC_IP"
echo "Imagen: $IMAGE_ID"
echo "================================="
