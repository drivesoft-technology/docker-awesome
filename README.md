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

Installs the latest Docker Engine CE and the `docker compose` plugin from Docker's apt repository.
Scripts for Ubuntu 18.04 / 20.04 / 24.04 / 26.04 are also in `docker-install/`.

```
bash docker-install/install-docker-engine-on-ubuntu22.sh
```


Install CTOP Monitor Containers
---------------------------------------------------

```
bash docker-install/install-ctop-monitor.sh
```


Install LEMP (Linux-Nginx-MariaDB-PHP 7.2)
---------------------------------------------------

```
sudo docker compose -f project-demo/lemp-stack/docker-compose.yml up -d
```

```
http://[IP ADDRESS] << Demo. Nginx v1.15.4-alpine

http://[IP ADDRESS]/info.php << Demo. PHP v7.2.10 (FPM)

http://[IP ADDRESS]:8080 << Demo. PhpMyAdmin v4.8.3 (MariaDB v10.3.9)
```


Install Multi Domain (Load + Server + DB)
---------------------------------------------------

```
sudo docker compose -f project-demo/multi-domain/docker-compose.yml up -d
```

```
http://[IP ADDRESS] << Demo. Nginx v1.15.4-alpine (Load Balancer)

http://[IP ADDRESS]:8000 - 8003 << Demo. main / site1 / site2 / site3

http://[IP ADDRESS]/info.php << Demo. PHP v7.2.10 (FPM)

http://[IP ADDRESS]:8080 << Demo. PhpMyAdmin v4.8.3 (MariaDB v10.3.10, MongoDB v4.1.3)
```


Install Layer 4 Load Balancing (Load + Server)
---------------------------------------------------

```
sudo docker compose -f project-demo/load-balancing-layer-4/docker-compose.yml up -d
```

```
http://[IP ADDRESS] << Demo. HAProxy v1.8.14-alpine >> Nginx v1.15.4-alpine x 2

http://[IP ADDRESS]:8000 << Demo. HAProxy Status

http://[IP ADDRESS]/info.php << Demo. PHP v7.2.10 (FPM)
```


Install Nginx v1.31.10-alpine + PHP v8.2.36 (FPM)
---------------------------------------------------

The first `up` builds the PHP image from the folder's Dockerfile (takes a few minutes).

```
sudo docker compose -f docker-build/php82fpm-with-nginx/docker-compose.yml up -d
```

```
http://[IP ADDRESS]:81 << Demo. PHP v8.2.36 (FPM) phpinfo
```

Other versions: `docker-build/php74fpm-with-nginx` ... `docker-build/php85fpm-with-nginx`.


Install Nginx v1.31.10-alpine + PHP v8.2.36 (FPM) + Phalcon v5.23.0
---------------------------------------------------

```
sudo docker compose -f docker-build/phalcon5-with-php82/docker-compose.yml up -d
```

```
http://[IP ADDRESS]:81 << Demo. PHP v8.2.36 (FPM) + Phalcon v5.23.0 phpinfo
```

Other versions: `docker-build/phalcon5-with-php74` ... `docker-build/phalcon5-with-php85`.


Install Nginx v1.15.12-alpine
---------------------------------------------------

```
sudo docker compose -f docker-compose/nginx-example/docker-compose.yml up -d
```

```
http://[IP ADDRESS] << Demo. Nginx v1.15.12-alpine
```


Install PHP v7.2.10 (FPM)
---------------------------------------------------

```
sudo docker compose -f docker-compose/php7-example/docker-compose.yml up -d
```


Install Node v8.9.4-alpine
---------------------------------------------------

```
sudo docker compose -f docker-compose/node-example/docker-compose.yml up -d
```

```
http://[IP ADDRESS]:8000 << Demo. Node.js + Express.js
```


Install MySQL v5.7.23 + PhpMyAdmin v4.8.3
---------------------------------------------------

```
sudo docker compose -f docker-compose/mysql-example/docker-compose.yml up -d
```

```
http://[IP ADDRESS]:8080 << Demo. PhpMyAdmin v4.8.3
```


Install MariaDB v11.8.3 + PhpMyAdmin v5.2.2
---------------------------------------------------

```
sudo docker compose -f docker-compose/mariadb-example/docker-compose.yml up -d
```

```
http://[IP ADDRESS]:8080 << Demo. PhpMyAdmin v5.2.2
```


Install MongoDB v4.1.3
---------------------------------------------------

```
sudo docker compose -f docker-compose/mongo-example/docker-compose.yml up -d
```


Install Redis Database v4.0.11-alpine
---------------------------------------------------

```
sudo docker compose -f docker-compose/redis-example/docker-compose.yml up -d
```
