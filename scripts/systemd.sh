#!/bin/bash

set -e

# Detectar usuario de la imagen (AWS ubuntu / Azure azureuser)
APP_USER=$(ls /home | head -n 1)

echo "Configurando nodeapp con usuario: $APP_USER"


cat <<EOF | sudo tee /etc/systemd/system/nodeapp.service > /dev/null
[Unit]
Description=Node App
After=network.target

[Service]
WorkingDirectory=/opt/nodeapp
ExecStart=/usr/bin/node /opt/nodeapp/app.js
Restart=always
User=$APP_USER
Environment=NODE_ENV=production

[Install]
WantedBy=multi-user.target
EOF


sudo systemctl daemon-reload
sudo systemctl enable nodeapp
