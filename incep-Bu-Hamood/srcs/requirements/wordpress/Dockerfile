FROM alpine:3.19

# Install PHP-FPM and necessary PHP extensions
RUN apk update && apk upgrade && \
    apk add --no-cache \
    php81 \
    php81-fpm \
    php81-mysqli \
    php81-pdo \
    php81-pdo_mysql \
    php81-json \
    php81-openssl \
    php81-curl \
    php81-zlib \
    php81-xml \
    php81-phar \
    php81-intl \
    php81-dom \
    php81-xmlreader \
    php81-xmlwriter \
    php81-simplexml \
    php81-ctype \
    php81-mbstring \
    php81-gd \
    php81-zip \
    php81-opcache \
    php81-session \
    php81-tokenizer \
    php81-fileinfo \
    php81-iconv \
    curl \
    wget \
    unzip \
    mariadb-client \
    && rm -rf /var/cache/apk/*

# Create necessary directories
RUN mkdir -p /var/www/html/wordpress \
    && mkdir -p /run/php \
    && chown -R nobody:nobody /var/www/html \
    && chown -R nobody:nobody /run/php

# Download and install WP-CLI
RUN wget https://raw.githubusercontent.com/wp-cli/wp-cli/v2.8.1/phar/wp-cli.phar -O /usr/local/bin/wp \
    && chmod +x /usr/local/bin/wp

# Copy PHP-FPM configuration
COPY conf/www.conf /etc/php81/php-fpm.d/www.conf

# Copy entrypoint script
COPY tools/docker-entrypoint.sh /usr/local/bin/docker-entrypoint.sh
RUN chmod +x /usr/local/bin/docker-entrypoint.sh

# Set working directory
WORKDIR /var/www/html/wordpress

# Change to nobody user
USER nobody

# Expose PHP-FPM port
EXPOSE 9000

# Set entrypoint
ENTRYPOINT ["/usr/local/bin/docker-entrypoint.sh"]

# Start PHP-FPM
CMD ["php-fpm81", "--nodaemonize"]