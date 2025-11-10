#!/bin/bash
sudo yum update -y
sudo amazon-linux-extras install nginx1 -y
sudo systemctl enable nginx
sudo systemctl start nginx
sudo bash -c 'cat > /etc/nginx/nginx.conf <<EOF
events {}
http {
    server {
        listen 80;
        location / {
            proxy_pass http://${INTERNAL_ALB_DNS};
        }
    }
}
EOF'
sudo systemctl reload nginx

