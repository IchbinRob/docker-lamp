FROM php:8.1-fpm

# Installing dependencies for building the PHP modules
RUN apt update && \
    apt install -y zip libzip-dev libpng-dev libicu-dev libxml2-dev

# Installing additional PHP modules
RUN docker-php-ext-install mysqli pdo pdo_mysql gd zip intl xml

# Cleaning APT cache
RUN apt clean


RUN addgroup --gid 1000 --system wordpress
RUN adduser --ingroup wordpress --shell /bin/sh wordpress
USER wordpress
# RUN sed -i "s/user = www-data/user = wordpress/g" /usr/local/etc/php-fpm.d/www.conf
# RUN sed -i "s/group = www-data/group = wordpress/g" /usr/local/etc/php-fpm.d/www.conf