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
| [`docker-install/`](docker-install) | Install scripts for Ubuntu: Docker, Nginx, Node.js, PHP + Composer |
| [`docker-files/`](docker-files) | Prebuilt PHP extension binaries (`.so`: Phalcon 5.3.1, MongoDB 1.17.0, PSR 1.2.0) for PHP 7.4 – 8.2 |
| [`docker-php/`](docker-php) | PHP 7.2 framework stacks: Laravel 5.7, Phalcon 3, Yii |


## docker-build

Nginx serves `nginx/www` on `http://[IP ADDRESS]:81` (a page with the PHP version and extensions); PHP-FPM is also published on `127.0.0.1:91` (this machine only).
The first `up` builds the PHP image from the folder's Dockerfile, which takes a few minutes.
`phalcon5-with-php81` … `php84` pull the prebuilt `keptcode/php8Xphalcon5:5.24.1` images (amd64 + arm64) from Docker Hub instead.

| Folder | PHP | Extras |
|---|---|---|
| `php74fpm-with-nginx` | 7.4.33 | Composer, MongoDB driver |
| `php80fpm-with-nginx` | 8.0.30 | Composer, MongoDB driver |
| `php81fpm-with-nginx` | 8.1.34 (end-of-life) | Composer, Redis, MongoDB driver |
| `php82fpm-with-nginx` | 8.2.36 | 〃 |
| `php83fpm-with-nginx` | 8.3.37 | 〃 |
| `php84fpm-with-nginx` | 8.4.28 | 〃 |
| `php85fpm-with-nginx` | 8.5.13 | 〃 |
| `phalcon5-with-php74` | 7.4.33 | Phalcon 5.4.0, Composer, MongoDB driver |
| `phalcon5-with-php80` | 8.0.30 | Phalcon 5.11.1, Composer, MongoDB driver |
| `phalcon5-with-php81` … `phalcon5-with-php85` | 8.1.34 … 8.5.13 | Phalcon 5.24.1, Composer, Redis, MongoDB driver |
| `mongodb-with-php74` | 7.4.33 | Composer, MongoDB driver |
| `mongodb-with-php83` | 8.3.37 | Composer, MongoDB driver |
| `laravel11-with-php83` | 8.3.37 | Composer, MongoDB driver (base for a Laravel 11 app, Laravel not included) |

**WordPress** (`php82fpm-with-wordpress`, `php83fpm-with-wordpres`): PHP 8.2 / 8.3 + MariaDB 12.3.4. `www/` holds a PHP info page: put WordPress there.
Set the database passwords first: `cp .env.example .env` in the stack folder, then edit `.env`.

```
http://[IP ADDRESS]        << Nginx + PHP-FPM
http://127.0.0.1:18000   << PhpMyAdmin v5.2.3
127.0.0.1:13306          << MariaDB v12.3.4
```

**Node REST API** (`node-with-restapi`): Node 24.23.0 + Express. Install dependencies first:

```
cd docker-build/node-with-restapi/app && npm install && cd -
sudo docker compose -f docker-build/node-with-restapi/docker-compose.yml up -d
```

```
http://[IP ADDRESS]:81  << REST API
```


## project-demo

PHP-FPM runs PHP 8.5.13 and WordPress 7.2 runs on PHP 8.5; Nginx, MariaDB, MongoDB and PhpMyAdmin use the current images.
`wordpress-stack` reads its database passwords from `.env`: run `cp .env.example .env` in its folder and edit it first.

| Folder | Services | URLs |
|---|---|---|
| `lemp-stack` | Nginx, PHP-FPM, MariaDB 12.3.4, PhpMyAdmin 5.2.3 | `:80`, `:80/info.php`, `127.0.0.1:8080` PhpMyAdmin |
| `multi-domain` | Nginx balancer → 4 Nginx sites, PHP-FPM, MariaDB 12.3.4, MongoDB 8.3.18, PhpMyAdmin 5.2.3 | `:80` balancer, `:8000` – `:8003` sites, `127.0.0.1:8080` PhpMyAdmin |
| `load-balancing-layer-4` | HAProxy 3.4.9 → 2 Nginx, PHP-FPM | `:80`, `127.0.0.1:8000` HAProxy stats, `:8001` / `:8002` servers |
| `wordpress-stack` | Nginx, WordPress 7.2 (PHP 8.5), MariaDB 12.3.4, MongoDB 8.3.18, PhpMyAdmin 5.2.3 | `:8100`, `127.0.0.1:8080` PhpMyAdmin |
| `node-mongo-api` | Node 24.23.0, MongoDB 8.3.18 | `:8000` |

`wordpress-stack` copies WordPress into `www/` on first start.


## docker-compose

| Folder | Image | Port |
|---|---|---|
| `nginx-example` | Nginx 1.31.10-alpine3.24 | `:80` |
| `nginx-php7-fpm` | Nginx 1.31.10-alpine3.24 + PHP 7.2.10 (FPM) | `:80` |
| `phalcon-php7-fpm` | Nginx 1.31.10-alpine3.24 + PHP 7.2.34 (FPM) + Phalcon 3.4.5, built on first `up` | `:80` |
| `php7-example` | PHP 7.2.10 (FPM) | `127.0.0.1:9000` |
| `node-example` | Node 24.23.0-alpine + Express | `:8000` |
| `mysql-example` | MySQL 8.4.13.1 + PhpMyAdmin 5.2.3 | `127.0.0.1:3306`, `127.0.0.1:8080` |
| `mariadb-example` | MariaDB 12.3.4 + PhpMyAdmin 5.2.3 | `127.0.0.1:3306`, `127.0.0.1:8080` |
| `mongo-example` | MongoDB 8.3.18 | `127.0.0.1:27017` |
| `redis-example` | Redis 8.6.10-alpine | `127.0.0.1:6379` |


## docker-php

PHP 7.2.34 (FPM, Composer) + Nginx 1.31.10 + MariaDB 12.3.4 + PhpMyAdmin 5.2.3. The first `up` builds the PHP image.
All three use the same container names and ports (`:80`, `:443`, `:3306`, `:8080`, `:9000`), so run one at a time.

| Folder | Framework | Setup |
|---|---|---|
| `php7-laravel5` | Laravel 5.7 (`www/laravelapp`) | `docker exec docker-php7fpm sh -c "cd laravelapp && composer install && php artisan key:generate"` |
| `php7-phalcon3` | Phalcon 3.4.5 extension | Put your app in `www/` |
| `php7-yii3` | none (PHP 7.2 runs Yii 2) | Put your app in `www/` |

See each folder's README for details.


## docker-install

Versions each script installs (checked 2026-12-09):

| Script | Ubuntu 20.04 | 22.04 | 24.04 | 26.04 |
|---|---|---|---|---|
| `install-docker-engine-on-ubuntuXX.sh` (+ `docker compose` plugin) | 28.1.1 | 29.10.1 | 29.10.1 | 29.10.1 |
| `install-docker-compose-on-ubuntuXX.sh` (standalone `docker-compose`) | v5.8.1 | v5.8.1 | v5.8.1 | v5.8.1 |
| `install-nginx-on-ubuntuXX.sh` (nginx.org mainline; stable on 20.04) | 1.28.0 | 1.31.10 | 1.31.10 | 1.31.10 |
| `install-nodejs-NN-on-ubuntuXX.sh` (NN = 20, 22, 24) | ✓ | ✓ | ✓ | ✓ |
| `install-phpNN-fpm-and-composer-on-ubuntuXX.sh` | 7.4 | 7.4, 8.0 – 8.5 | 7.4, 8.0 – 8.5 | 8.5 |

- Node.js: 20.20.2 (end-of-life), 22.24.0, 24.24.0 from NodeSource, with the latest npm the version supports.
- PHP: FPM + mysql, redis, mongodb, zip, gd extensions and Composer 2.11.3.
  22.04 / 24.04 use the `ondrej/php` PPA (7.4.33, 8.0.30, 8.1.34, 8.2.36, 8.3.37, 8.4.28, 8.5.13).
  The PPA does not publish for 20.04 or 26.04, so those use Ubuntu's own PHP (7.4.3 and 8.5.4).
- Ubuntu 20.04 is end-of-life: Docker and nginx.org no longer publish newer versions for it.

Run with `bash docker-install/<script>.sh`. Pick the file that matches your Ubuntu version in [`docker-install/`](docker-install).


## Security

Database, PHP-FPM, PhpMyAdmin and HAProxy stats ports listen on `127.0.0.1` only, so other machines cannot reach them.
From another machine, use an SSH tunnel, e.g. `ssh -L 8080:127.0.0.1:8080 user@server`, then open `http://127.0.0.1:8080`.
The WordPress stacks read passwords from `.env` (not committed); the other demo stacks still use simple hardcoded passwords such as `123456`: change them before running on a public server.
node-mongo-api checks passwords (stored as scrypt hashes), allows 10 wrong passwords per IP per 15 minutes, takes the token only from the `x-access-token` header, lets only admins list users, and reads `JWT_SECRET` / `CORS_ORIGIN` from `.env` (see `.env.example` and `deploy/note.txt`).
Every nginx server block hides the nginx version (`server_tokens off`) and refuses dotfiles such as `.env` and `.git` (`.well-known` stays reachable).
The PHP 7.x stacks (`docker-php/`, `nginx-php7-fpm`, `php7-example`, `phalcon-php7-fpm`, and PHP 7.4/8.0/8.1 in `docker-build/`) run end-of-life PHP with no security fixes: use them for local testing only.
