FROM alpine:3.19

# Install MariaDB server and client
RUN apk update && apk upgrade && \
    apk add --no-cache \
    mariadb \
    mariadb-client \
    mariadb-server-utils \
    && rm -rf /var/cache/apk/*

# Create necessary directories
RUN mkdir -p /var/lib/mysql \
    && mkdir -p /run/mysqld \
    && mkdir -p /etc/mysql/mariadb.conf.d

# Set correct ownership
RUN chown -R mysql:mysql /var/lib/mysql \
    && chown -R mysql:mysql /run/mysqld \
    && chmod 755 /run/mysqld

# Copy MariaDB configuration
COPY conf/50-server.cnf /etc/mysql/mariadb.conf.d/50-server.cnf

# Copy initialization script
COPY tools/docker-entrypoint.sh /usr/local/bin/docker-entrypoint.sh
RUN chmod +x /usr/local/bin/docker-entrypoint.sh

# Set the correct user
USER mysql

# Expose MariaDB port
EXPOSE 3306

# Set entrypoint
ENTRYPOINT ["/usr/local/bin/docker-entrypoint.sh"]

# Start MariaDB
CMD ["mariadbd", "--user=mysql"]