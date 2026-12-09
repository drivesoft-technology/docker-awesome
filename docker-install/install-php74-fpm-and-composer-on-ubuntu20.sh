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
# Check the installer against its published SHA-384 before running it
EXPECTED="$(curl -fsSL https://composer.github.io/installer.sig)"
curl -fsSL https://getcomposer.org/installer -o composer-setup.php
echo "$EXPECTED  composer-setup.php" | sha384sum -c - || { rm -f composer-setup.php; echo "Composer installer checksum mismatch" >&2; exit 1; }
php composer-setup.php --quiet
rm composer-setup.php
chmod +x composer.phar

sudo mv composer.phar /usr/local/bin/composer
composer -V # Composer version 2.11.3
