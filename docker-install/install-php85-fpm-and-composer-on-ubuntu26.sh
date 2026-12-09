#!/bin/sh

# Ubuntu 26.04: PHP 8.5 from Ubuntu's own archive (the ondrej/php PPA does not publish for 26.04 yet)
sudo apt update -y && sudo apt upgrade -y
sudo apt install software-properties-common curl -y
sudo add-apt-repository universe -y
sudo apt update -y

# PHP 8.5.4 (FPM)
sudo apt install php8.5-fpm php8.5-cli php8.5-mysql php-redis php-mongodb php8.5-zip php8.5-gd -y
php -v # PHP 8.5.4 (cli)

# Composer version 2.11.3
curl -sS https://getcomposer.org/installer | php
chmod +x composer.phar

sudo mv composer.phar /usr/local/bin/composer
composer -V # Composer version 2.11.3
