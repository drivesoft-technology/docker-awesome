Getting started for Docker Engine CE (Free Version)
---------------------------------------------------

```
sudo mkdir -p /build && cd /build

sudo apt-get install git -y

sudo git clone https://github.com/drivesoft-technology/docker-awesome.git

cd /build/docker-awesome
```


Install Docker Engine CE + Docker Compose plugin (Free Version)
---------------------------------------------------

```
bash docker-install/install-docker-engine-on-ubuntu22.sh
```


Install LEMP Stack (Linux-Nginx-MariaDB-Php7)
---------------------------------------------------

```
sudo docker compose -f docker-php/php7-phalcon3/docker-compose.yml up -d
```


Install Phalcon Framework 3
---------------------------------------------------

The PHP image includes the Phalcon 3.4.5 extension and Composer. Put your app in `www/`, then:

```
docker exec -it docker-php7fpm sh

cd <your app> && composer install
```

```
http://[IP ADDRESS] << Demo. Nginx v1.31.10-alpine3.24

http://[IP ADDRESS]/info.php << Demo. PHP v7.2.34 (Info) 

http://127.0.0.1:8080 << Demo. PhpMyAdmin v5.2.3 (this machine only)
```