#!/bin/sh

sudo apt update -y && sudo apt upgrade -y
sudo apt install software-properties-common curl -y

sudo add-apt-repository ppa:ondrej/php -y
sudo apt update -y

# PHP 8.3.37 (FPM)
sudo apt install php8.3-fpm php8.3-cli php8.3-mysql php8.3-redis php8.3-mongodb php8.3-zip php8.3-gd -y
php -v # PHP 8.3.37 (cli)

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
