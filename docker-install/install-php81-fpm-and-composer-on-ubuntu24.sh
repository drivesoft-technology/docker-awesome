#!/bin/sh

sudo apt update -y && sudo apt upgrade -y
sudo apt install software-properties-common curl -y

sudo add-apt-repository ppa:ondrej/php -y
sudo apt update -y

# PHP 8.1.34 (FPM)
sudo apt install php8.1-fpm php8.1-cli php8.1-mysql php8.1-redis php8.1-mongodb php8.1-zip php8.1-gd -y
php -v # PHP 8.1.34 (cli)

# Composer version 2.11.3
curl -sS https://getcomposer.org/installer | php
chmod +x composer.phar

sudo mv composer.phar /usr/local/bin/composer
composer -V # Composer version 2.11.3
