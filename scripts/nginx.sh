#!/bin/bash
set -e

sudo apt install nginx -y

sudo bash -c 'cat > /etc/nginx/sites-available/default <<EOF
server {

    listen 80;

    location / {
        proxy_pass http://localhost:3000;
    }
}
EOF'

sudo nginx -t

sudo systemctl restart nginx
sudo systemctl enable nginx
