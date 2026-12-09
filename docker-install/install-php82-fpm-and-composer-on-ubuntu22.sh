#!/bin/sh

sudo apt update -y && sudo apt upgrade -y
sudo apt install software-properties-common curl -y

sudo add-apt-repository ppa:ondrej/php -y
sudo apt update -y

# PHP 8.2.36 (FPM)
sudo apt install php8.2-fpm php8.2-cli php8.2-mysql php8.2-redis php8.2-mongodb php8.2-zip php8.2-gd -y
php -v # PHP 8.2.36 (cli)

# Composer version 2.11.3
curl -sS https://getcomposer.org/installer | php
chmod +x composer.phar

sudo mv composer.phar /usr/local/bin/composer
composer -V # Composer version 2.11.3
