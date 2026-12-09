FROM php:7.4.33-fpm
LABEL maintainer="Eakkabin Jaikeawma <eakakbin.max@outlook.com>"

ARG PSR_VERSION=1.2.0

RUN set -xe && \
    ## Debian 11 (bullseye) is end-of-life: packages moved to archive.debian.org ##
    sed -i "s#deb.debian.org#archive.debian.org#g; /bullseye-updates/d" /etc/apt/sources.list && \
    apt-get update && apt-get install -y build-essential curl git gzip libzip-dev zip libonig-dev --no-install-recommends && \
    docker-php-ext-install -j$(nproc) iconv pdo mysqli pdo_mysql mbstring sockets zip && \
    docker-php-ext-configure zip && \
    # Download PHP Composer
    EXPECTED="$(curl -fsSL https://composer.github.io/installer.sig)" && \
    curl -fsSL https://getcomposer.org/installer -o composer-setup.php && \
    echo "$EXPECTED  composer-setup.php" | sha384sum -c - && \
    php composer-setup.php --quiet --install-dir=/usr/local/bin --filename=composer && \
    rm composer-setup.php && \
    # Download Mongo DB
    git clone --depth 1 --branch 1.20.1 https://github.com/mongodb/mongo-php-driver.git && cd mongo-php-driver && \
    git submodule update --init && phpize && ./configure && make all && make install && \
    echo "[mongodb]" >> /usr/local/etc/php/conf.d/mongodb.ini && \
    echo "extension=mongodb.so" >> /usr/local/etc/php/conf.d/docker-php-ext-mongodb.ini && \
    cd .. && \
    ## Download PSR ##
    curl -LO https://github.com/jbboehr/php-psr/archive/v${PSR_VERSION}.tar.gz && \
    tar xzf ${PWD}/v${PSR_VERSION}.tar.gz && \
    docker-php-ext-install -j $(getconf _NPROCESSORS_ONLN) \
        ${PWD}/php-psr-${PSR_VERSION} \
    && \
    # Remove all temp files
    rm -r \
        ${PWD}/mongo-php-driver \
        ${PWD}/v${PSR_VERSION}.tar.gz \
        ${PWD}/php-psr-${PSR_VERSION} \
    && \
    apt-get clean && apt autoremove -y && \
    rm -r /var/lib/apt/lists/* && rm -rf /tmp/* /var/tmp/*

WORKDIR /usr/share/nginx/html
EXPOSE 9000

CMD ["php-fpm"]