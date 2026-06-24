#!/bin/bash

set -e

echo "Construyendo imagen AWS con Packer..."
packer build . | tee build.log

echo "Buscando AMI más reciente..."

AMI_ID=$(aws ec2 describe-images \
  --owners self \
  --query 'sort_by(Images,&CreationDate)[-1].ImageId' \
  --output text \
  --region us-west-1)

echo "AMI encontrada: $AMI_ID"

echo "Lanzando instancia EC2..."

INSTANCE_ID=$(aws ec2 run-instances \
  --image-id $AMI_ID \
  --instance-type t3.micro \
  --security-group-ids sg-0f5c0b7cf5f1ed348 \
  --subnet-id subnet-0113e2cb5ca38a3d6 \
  --associate-public-ip-address \
  --query 'Instances[0].InstanceId' \
  --output text \
  --region us-west-1)

echo "Instancia creada: $INSTANCE_ID"

echo "Esperando a que arranque..."

aws ec2 wait instance-running \
  --instance-ids $INSTANCE_ID \
  --region us-west-1

PUBLIC_IP=$(aws ec2 describe-instances \
  --instance-ids $INSTANCE_ID \
  --query 'Reservations[0].Instances[0].PublicIpAddress' \
  --output text \
  --region us-west-1)

echo "----------------------------------"
echo "Instancia desplegada correctamente"
echo "IP pública: $PUBLIC_IP"
echo "URL: http://$PUBLIC_IP"
echo "----------------------------------"
