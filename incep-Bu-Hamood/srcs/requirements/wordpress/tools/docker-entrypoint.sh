#!/bin/sh

set -e

echo "=== WordPress Docker Entrypoint ==="

# Read secrets
if [ -f "/run/secrets/db_password" ]; then
    MYSQL_PASSWORD=$(cat /run/secrets/db_password)
else
    echo "Error: Database password secret not found!"
    exit 1
fi

if [ -f "/run/secrets/credentials" ]; then
    WP_ADMIN_PASSWORD=$(cat /run/secrets/credentials)
else
    echo "Error: WordPress admin credentials secret not found!"
    exit 1
fi

# Wait for MariaDB to be ready
echo "=== Waiting for MariaDB to be ready ==="
while ! mysqladmin ping -h"$MYSQL_HOST" --silent; do
    echo "MariaDB is unavailable - sleeping"
    sleep 2
done
echo "MariaDB is up!"

# Change to WordPress directory
cd /var/www/html/wordpress

# Download WordPress if not exists
if [ ! -f wp-config.php ]; then
    echo "=== Downloading WordPress ==="
    wp core download --allow-root
    
    echo "=== Creating wp-config.php ==="
    wp config create \
        --dbname="$MYSQL_DATABASE" \
        --dbuser="$MYSQL_USER" \
        --dbpass="$MYSQL_PASSWORD" \
        --dbhost="$MYSQL_HOST" \
        --allow-root

    echo "=== Installing WordPress ==="
    wp core install \
        --url="https://$DOMAIN_NAME" \
        --title="$WP_TITLE" \
        --admin_user="$WP_ADMIN_USER" \
        --admin_password="$WP_ADMIN_PASSWORD" \
        --admin_email="$WP_ADMIN_EMAIL" \
        --allow-root

    echo "=== Creating additional user ==="
    wp user create \
        "$WP_USER" "$WP_USER_EMAIL" \
        --user_pass="$WP_USER_PASSWORD" \
        --role=author \
        --allow-root

    echo "=== Setting correct permissions ==="
    chown -R nobody:nobody /var/www/html/wordpress
    
    echo "=== WordPress installation completed ==="
else
    echo "=== WordPress already installed ==="
fi

echo "=== Starting PHP-FPM ==="
exec "$@"