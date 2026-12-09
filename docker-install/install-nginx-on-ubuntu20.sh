#!/bin/sh

sudo apt update -y && sudo apt upgrade -y
sudo apt install curl gnupg2 ca-certificates lsb-release ubuntu-keyring -y

# Trust the nginx key only if its fingerprints match the ones published at nginx.org/en/linux_packages.html
curl -fsSL https://nginx.org/keys/nginx_signing.key -o /tmp/nginx_signing.key
KEYS="$(gpg --show-keys --with-colons /tmp/nginx_signing.key | awk -F: '$1=="pub"{p=1} $1=="sub"{p=0} $1=="fpr"&&p{print $10}' | sort | tr '\n' ' ')"
[ "$KEYS" = "573BFD6B3D8FBC641079A6ABABF5BD827BD9BF62 8540A6F18833A80E9C1653A42FD21310B49F6B46 9E9BE90EACBCDE69FE9B204CBCDCD8A38D88A2B3 " ] || { echo "nginx key fingerprint mismatch: $KEYS" >&2; exit 1; }
gpg --dearmor < /tmp/nginx_signing.key | sudo tee /usr/share/keyrings/nginx-archive-keyring.gpg >/dev/null
rm /tmp/nginx_signing.key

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
