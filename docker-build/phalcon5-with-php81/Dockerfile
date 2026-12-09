FROM php:8.1.34-fpm
LABEL maintainer="Eakkabin Jaikeawma <eakakbin.max@outlook.com>"

ARG PHALCON_VERSION=5.23.0
ENV TZ=Asia/Bangkok

# PHP 8.1 is end-of-life, so php:8.1 base images are no longer rebuilt:
# apt-get upgrade pulls in the Debian security fixes (openssl, glibc, perl, ...)
RUN set -xe && \
    apt-get update && apt-get upgrade -y && apt-get install -y build-essential curl git gzip libzip-dev zip libonig-dev --no-install-recommends && \
    docker-php-ext-install -j$(nproc) iconv pdo mysqli pdo_mysql mbstring sockets zip && \
    pecl install redis && \
    docker-php-ext-enable redis && \
    docker-php-ext-configure zip && \
    ## Download PHP Composer ##
    EXPECTED="$(curl -fsSL https://composer.github.io/installer.sig)" && \
    curl -fsSL https://getcomposer.org/installer -o composer-setup.php && \
    echo "$EXPECTED  composer-setup.php" | sha384sum -c - && \
    php composer-setup.php --quiet --install-dir=/usr/local/bin --filename=composer && \
    rm composer-setup.php && \
    ## Download Mongo DB ##
    git clone --depth 1 --branch 2.5.10 https://github.com/mongodb/mongo-php-driver.git && cd mongo-php-driver && \
    git submodule update --init && phpize && ./configure && make all && make install && \
    echo "[mongodb]" >> /usr/local/etc/php/conf.d/mongodb.ini && \ 
    echo "extension=mongodb.so" >> /usr/local/etc/php/conf.d/docker-php-ext-mongodb.ini && \
    cd .. && \
    ## Download Phalcon ##
    CFLAGS="-Wno-incompatible-pointer-types" pecl install phalcon-${PHALCON_VERSION} && \
    echo "[phalcon]" >> /usr/local/etc/php/conf.d/phalcon.ini && \
    echo "extension=phalcon.so" >> /usr/local/etc/php/conf.d/docker-php-ext-phalcon.ini && \
    ## Remove all temp files ##
    rm -r ${PWD}/mongo-php-driver && \
    apt-get clean && apt autoremove -y && \
    rm -r /var/lib/apt/lists/* && rm -rf /tmp/* /var/tmp/*

RUN php --ri phalcon

WORKDIR /usr/share/nginx/html
EXPOSE 9000

CMD ["php-fpm"]