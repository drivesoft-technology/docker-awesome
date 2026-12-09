FROM php:7.2.34-fpm-alpine
LABEL maintainer="Eakkabin Jaikeawma <eakakbin.max@outlook.com>"

RUN set -xe && \
    apk add --no-cache git unzip && \
    docker-php-ext-install -j$(nproc) mysqli pdo_mysql

COPY --from=composer:2.2 /usr/bin/composer /usr/local/bin/composer

WORKDIR /usr/share/nginx/html
EXPOSE 9000

CMD ["php-fpm"]
