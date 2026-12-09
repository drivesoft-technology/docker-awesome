#!/bin/sh

sudo apt update -y && sudo apt upgrade -y
sudo apt install software-properties-common curl -y

sudo add-apt-repository ppa:ondrej/php -y
sudo apt update -y

# PHP 7.4.33 (FPM)
sudo apt install php7.4-fpm php7.4-cli php7.4-mysql php7.4-redis php7.4-mongodb php7.4-zip php7.4-gd -y
php -v # PHP 7.4.33 (cli)

# Composer version 2.11.3
curl -sS https://getcomposer.org/installer | php
chmod +x composer.phar

sudo mv composer.phar /usr/local/bin/composer
composer -V # Composer version 2.11.3
