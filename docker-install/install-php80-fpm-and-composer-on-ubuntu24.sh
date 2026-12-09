#!/bin/sh

sudo apt update -y && sudo apt upgrade -y
sudo apt install software-properties-common curl -y

sudo add-apt-repository ppa:ondrej/php -y
sudo apt update -y

# PHP 8.0.30 (FPM)
sudo apt install php8.0-fpm php8.0-cli php8.0-mysql php8.0-redis php8.0-mongodb php8.0-zip php8.0-gd -y
php -v # PHP 8.0.30 (cli)

# Composer version 2.11.3
curl -sS https://getcomposer.org/installer | php
chmod +x composer.phar

sudo mv composer.phar /usr/local/bin/composer
composer -V # Composer version 2.11.3
