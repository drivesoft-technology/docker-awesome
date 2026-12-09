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


Build and run PHP 8.3.37 (FPM) + MongoDB driver 2.5.10 + Nginx 1.31.10
---------------------------------------------------

The first `up` builds the PHP image (Composer and the MongoDB driver are compiled in), which takes a few minutes.

```
sudo docker compose -f docker-build/mongodb-with-php83/docker-compose.yml up -d
```

```
http://[IP ADDRESS]:81 << Demo. Nginx v1.31.10-alpine3.24 + PHP v8.3.37 (version and extensions page)
127.0.0.1:91           << PHP-FPM (this machine only)
```

Stop it:

```
sudo docker compose -f docker-build/mongodb-with-php83/docker-compose.yml down
```
