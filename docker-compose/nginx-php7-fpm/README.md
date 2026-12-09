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


Install Nginx v1.31.10-alpine3.24 + PHP v7.2.10 (FPM)
---------------------------------------------------

```
sudo docker compose -f docker-compose/nginx-php7-fpm/docker-compose.yml up -d
```

```
http://[IP ADDRESS] << Demo. Nginx v1.31.10-alpine3.24

http://[IP ADDRESS]/info.php << Demo. PHP v7.2.10 (FPM) 
```