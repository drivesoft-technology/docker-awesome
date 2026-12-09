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


Install Nginx v1.15.4-alpine + PHP v7.2.34 (FPM) + Phalcon v3.4.5
---------------------------------------------------

The first `up` builds the PHP image (compiles Phalcon, takes a few minutes).

```
sudo docker compose -f docker-compose/phalcon-php7-fpm/docker-compose.yml up -d
```

```
http://[IP ADDRESS] << Demo. Nginx v1.15.4-alpine

http://[IP ADDRESS]/info.php << Demo. PHP v7.2.34 (Info) 
```