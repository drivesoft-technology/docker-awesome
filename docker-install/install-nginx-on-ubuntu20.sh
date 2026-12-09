#!/bin/sh

sudo apt update -y && sudo apt upgrade -y
sudo apt install curl gnupg2 ca-certificates lsb-release ubuntu-keyring -y

curl https://nginx.org/keys/nginx_signing.key | gpg --dearmor | sudo tee /usr/share/keyrings/nginx-archive-keyring.gpg >/dev/null
gpg --dry-run --quiet --no-keyring --import --import-options import-show /usr/share/keyrings/nginx-archive-keyring.gpg

# Nginx (nginx.org stable)
echo "deb [signed-by=/usr/share/keyrings/nginx-archive-keyring.gpg] http://nginx.org/packages/ubuntu `lsb_release -cs` nginx" | sudo tee /etc/apt/sources.list.d/nginx.list
printf "Package: *\nPin: origin nginx.org\nPin: release o=nginx\nPin-Priority: 900\n" | sudo tee /etc/apt/preferences.d/99nginx

# Remove Apache2 (if installed)
sudo systemctl stop apache2 2>/dev/null
sudo apt-get purge -y apache2 apache2-utils apache2-bin
sudo rm -rf /etc/apache2
sudo apt autoremove -y

# Update
sudo apt update -y
sudo apt install nginx -y

# Check Version
nginx -v # nginx version: nginx/1.28.0 (last nginx.org build for Ubuntu 20.04)

# Remove & Clear
sudo apt autoremove -y

# Enable
sudo nginx
sudo systemctl enable nginx && sudo systemctl status nginx

# Check
curl -I 127.0.0.1
