FROM php:7.2.34-fpm-alpine
LABEL maintainer="Eakkabin Jaikeawma <eakakbin.max@outlook.com>"

ARG PHALCON_VERSION=3.4.5

RUN set -xe && \
    apk add --no-cache git unzip && \
    apk add --no-cache --virtual .build-deps $PHPIZE_DEPS bash && \
    docker-php-ext-install -j$(nproc) mysqli pdo_mysql && \
    ## Build Phalcon 3 from source (not on PECL) ##
    git clone --depth 1 --branch v${PHALCON_VERSION} https://github.com/phalcon/cphalcon.git /tmp/cphalcon && \
    cd /tmp/cphalcon/build && ./install && \
    docker-php-ext-enable phalcon && \
    ## Remove all temp files ##
    cd / && rm -rf /tmp/cphalcon && apk del .build-deps

RUN php --ri phalcon

COPY --from=composer:2.2 /usr/bin/composer /usr/local/bin/composer

WORKDIR /usr/share/nginx/html
EXPOSE 9000

CMD ["php-fpm"]
