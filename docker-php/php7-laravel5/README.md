Getting started for Docker Engine CE (Free Version)
---------------------------------------------------

```
sudo mkdir -p build && cd build

sudo apt-get install git -y

sudo git clone https://github.com/drivesoft-technology/docker-awesome.git

cd docker-awesome
```


Install Docker Engine CE + Docker Compose plugin (Free Version)
---------------------------------------------------

```
bash docker-install/install-docker-engine-on-ubuntu22.sh
```


Install LEMP Stack (Linux-Nginx-MariaDB-Php7)
---------------------------------------------------

```
sudo docker compose -f docker-php/php7-laravel5/docker-compose.yml up -d
```


Install Laravel Framework 5
---------------------------------------------------

```
chmod -R 0777 docker-php/php7-laravel5/www/laravelapp/storage

docker exec -it docker-php7fpm sh 

cd laravelapp && composer install && php artisan key:generate
```

```
http://[IP ADDRESS] << Demo. Laravel 5.7 (Nginx v1.31.10-alpine3.24 + PHP v7.2.34)

http://127.0.0.1:8080 << Demo. PhpMyAdmin v5.2.3 (this machine only)
```
