#!/bin/sh

# Ubuntu 20.04: PHP 7.4 from Ubuntu's own archive (the ondrej/php PPA no longer publishes for 20.04)
sudo apt update -y && sudo apt upgrade -y
sudo apt install software-properties-common curl -y
sudo add-apt-repository universe -y
sudo apt update -y

# PHP 7.4.3 (FPM)
sudo apt install php7.4-fpm php7.4-cli php7.4-mysql php-redis php-mongodb php7.4-zip php7.4-gd -y
php -v # PHP 7.4.3 (cli)

# Composer version 2.11.3
curl -sS https://getcomposer.org/installer | php
chmod +x composer.phar

sudo mv composer.phar /usr/local/bin/composer
composer -V # Composer version 2.11.3
