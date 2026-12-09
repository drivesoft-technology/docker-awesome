#!/bin/sh

sudo apt update -y && sudo apt upgrade -y
sudo apt install software-properties-common curl -y

sudo add-apt-repository ppa:ondrej/php -y
sudo apt update -y

# PHP 8.4.28 (FPM)
sudo apt install php8.4-fpm php8.4-cli php8.4-mysql php8.4-redis php8.4-mongodb php8.4-zip php8.4-gd -y
php -v # PHP 8.4.28 (cli)

# Composer version 2.11.3
curl -sS https://getcomposer.org/installer | php
chmod +x composer.phar

sudo mv composer.phar /usr/local/bin/composer
composer -V # Composer version 2.11.3
