# docker-awesome

Ready-to-run Docker Compose stacks and Ubuntu install scripts for PHP (Nginx + PHP-FPM, Phalcon, Laravel, WordPress), Node.js and databases.


## Quick start

```
sudo mkdir -p build && cd build
sudo apt-get install git -y
sudo git clone https://github.com/drivesoft-technology/docker-awesome.git
cd docker-awesome

# Docker Engine CE + docker compose plugin (also: ubuntu20 / ubuntu24 / ubuntu26)
bash docker-install/install-docker-engine-on-ubuntu22.sh

# Run any stack
sudo docker compose -f docker-build/php84fpm-with-nginx/docker-compose.yml up -d
```

Open `http://[IP ADDRESS]:81`.

Stop it with `sudo docker compose -f <folder>/docker-compose.yml down`.


## Layout

| Folder | What's inside |
|---|---|
| [`docker-build/`](docker-build) | Current stacks: Nginx + PHP 7.4 – 8.5, Phalcon 5, MongoDB, Laravel 11, WordPress, Node REST API |
| [`project-demo/`](project-demo) | Multi-service demos: LEMP, multi-domain, layer 4 load balancing, WordPress, Node + MongoDB |
| [`docker-compose/`](docker-compose) | Single-service examples: Nginx, PHP, Node, MySQL, MariaDB, MongoDB, Redis |
| [`docker-install/`](docker-install) | Install scripts for Ubuntu: Docker, Nginx, Node.js, PHP + Composer, ctop |
| [`docker-files/`](docker-files) | Prebuilt PHP extensions (Phalcon 5.3.1, MongoDB 1.17.0, PSR 1.2.0) for PHP 7.4 – 8.2 |
| [`docker-php/`](docker-php) | PHP 7.2 framework stacks: Laravel 5.7, Phalcon 3, Yii |
| [`ubuntu-install/`](ubuntu-install) | Legacy, see [below](#legacy) |


## docker-build

Nginx serves `nginx/www` on `http://[IP ADDRESS]:81` (a `phpinfo()` page); PHP-FPM is also published on `:91`.
The first `up` builds the PHP image from the folder's Dockerfile, which takes a few minutes.

| Folder | PHP | Extras |
|---|---|---|
| `php74fpm-with-nginx` | 7.4.33 | Composer, MongoDB driver |
| `php80fpm-with-nginx` | 8.0.30 | Composer, MongoDB driver |
| `php81fpm-with-nginx` | 8.1.34 | Composer, Redis, MongoDB driver |
| `php82fpm-with-nginx` | 8.2.36 | 〃 |
| `php83fpm-with-nginx` | 8.3.37 | 〃 |
| `php84fpm-with-nginx` | 8.4.28 | 〃 |
| `php85fpm-with-nginx` | 8.5.12 | 〃 |
| `phalcon5-with-php74` | 7.4.33 | Phalcon 5.4.0, Composer, MongoDB driver |
| `phalcon5-with-php80` | 8.0.30 | Phalcon 5.11.1, Composer, MongoDB driver |
| `phalcon5-with-php81` … `phalcon5-with-php85` | 8.1.34 … 8.5.12 | Phalcon 5.23.0, Composer, Redis, MongoDB driver |
| `mongodb-with-php74` | 7.4.33 | Composer, MongoDB driver |
| `mongodb-with-php83` | 8.3.16 | Composer, MongoDB driver |
| `laravel11-with-php83` | 8.3.31 | Composer, MongoDB driver (base for a Laravel 11 app, Laravel not included) |

**WordPress** (`php82fpm-with-wordpress`, `php83fpm-with-wordpres`): PHP 8.2 / 8.3 + MariaDB 11.6.2. `www/` holds a `phpinfo()` page: put WordPress there.

```
http://[IP ADDRESS]        << Nginx + PHP-FPM
http://[IP ADDRESS]:18000  << PhpMyAdmin v5.2.1
[IP ADDRESS]:13306         << MariaDB v11.6.2
```

**Node REST API** (`node-with-restapi`): Node 22.13.1 + Express. Install dependencies first:

```
cd docker-build/node-with-restapi/app && npm install && cd -
sudo docker compose -f docker-build/node-with-restapi/docker-compose.yml up -d
```

```
http://[IP ADDRESS]:81  << REST API
```


## project-demo

These demos use older images (PHP 7.2.10, Nginx 1.15).

| Folder | Services | URLs |
|---|---|---|
| `lemp-stack` | Nginx, PHP-FPM, MariaDB 10.3.9, PhpMyAdmin 4.8.3 | `:80`, `:80/info.php`, `:8080` PhpMyAdmin |
| `multi-domain` | Nginx balancer → 4 Nginx sites, PHP-FPM, MariaDB 10.3.10, MongoDB 4.1.3, PhpMyAdmin 4.8.3 | `:80` balancer, `:8000` – `:8003` sites, `:8080` PhpMyAdmin |
| `load-balancing-layer-4` | HAProxy 1.8.14 → 2 Nginx, PHP-FPM | `:80`, `:8000` HAProxy stats, `:8001` / `:8002` servers |
| `wordpress-stack` | Nginx, WordPress (PHP 7.3), MariaDB 10.3.9, MongoDB 4.1.3, PhpMyAdmin 4.8.3 | `:8100`, `:8080` PhpMyAdmin |
| `node-mongo-api` | Node 8.9.4, MongoDB 4.1.3 | `:8000` |

`wordpress-stack` copies WordPress into `www/` on first start.


## docker-compose

| Folder | Image | Port |
|---|---|---|
| `nginx-example` | Nginx 1.15.12-alpine | `:80` |
| `nginx-php7-fpm` | Nginx 1.15.4-alpine + PHP 7.2.10 (FPM) | `:80` |
| `php7-example` | PHP 7.2.10 (FPM) | `:9000` |
| `node-example` | Node 8.9.4-alpine + Express | `:8000` |
| `mysql-example` | MySQL 5.7.23 + PhpMyAdmin 4.8.3 | `:3306`, `:8080` |
| `mariadb-example` | MariaDB 11.8.3 + PhpMyAdmin 5.2.2 | `:3306`, `:8080` |
| `mongo-example` | MongoDB 4.1.3 | `:27017` |
| `redis-example` | Redis 4.0.11-alpine | `:6379` |


## docker-php

PHP 7.2.34 (FPM, Composer) + Nginx 1.15.4 + MariaDB 10.3.10 + PhpMyAdmin 4.8.3. The first `up` builds the PHP image.
All three use the same container names and ports (`:80`, `:443`, `:3306`, `:8080`, `:9000`), so run one at a time.

| Folder | Framework | Setup |
|---|---|---|
| `php7-laravel5` | Laravel 5.7 (`www/laravelapp`) | `docker exec docker-php7fpm sh -c "cd laravelapp && composer install && php artisan key:generate"` |
| `php7-phalcon3` | Phalcon 3.4.5 extension | Put your app in `www/` |
| `php7-yii3` | none (PHP 7.2 runs Yii 2) | Put your app in `www/` |

See each folder's README for details.


## docker-install

| Script | Ubuntu |
|---|---|
| `install-docker-engine-on-ubuntuXX.sh` | 20, 22, 24, 26 (also `…-on-gcp-with-debian9.sh`) |
| `install-docker-compose-on-ubuntuXX.sh` (standalone v1) | 20, 22 (also `…-on-gce.sh`) |
| `install-nginx-on-ubuntuXX.sh` | 22, 24, 26 |
| `install-nodejs-NN-on-ubuntuXX.sh` | Node 16, 18, 20, 22, 24 |
| `install-phpNN-fpm-and-composer-on-ubuntuXX.sh` | PHP 7.4, 8.0 – 8.5 |
| `install-ctop-monitor.sh` | Container monitor (`ctop`) |

Run with `bash docker-install/<script>.sh`. Pick the file that matches your Ubuntu version in [`docker-install/`](docker-install).


## Legacy

- `docker-compose/phalcon-php7-fpm` uses `codestep/php7fpm`, which is no longer on Docker Hub, so it does not start.
- `ubuntu-install/` installs Node 6 / 8 / 9 on Ubuntu 18.04.


## Security

Demo stacks ship with hardcoded passwords (`MYSQL_ROOT_PASSWORD`, PhpMyAdmin) and publish database ports to the host.
Change the passwords and remove the database `ports:` before running on a public server.
