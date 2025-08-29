#!/bin/sh

set -e

echo "=== MariaDB Docker Entrypoint ==="

# Read secrets
if [ -f "/run/secrets/db_root_password" ]; then
    MYSQL_ROOT_PASSWORD=$(cat /run/secrets/db_root_password)
else
    echo "Error: Root password secret not found!"
    exit 1
fi

if [ -f "/run/secrets/db_password" ]; then
    MYSQL_PASSWORD=$(cat /run/secrets/db_password)
else
    echo "Error: User password secret not found!"
    exit 1
fi

# Initialize database if it doesn't exist
if [ ! -d "/var/lib/mysql/mysql" ]; then
    echo "=== Initializing MariaDB database ==="
    
    # Install database
    mariadb-install-db --user=mysql --datadir=/var/lib/mysql

    # Start temporary MariaDB instance for setup
    mariadbd --user=mysql --bootstrap --verbose=0 --skip-name-resolve --skip-networking=0 << EOF
USE mysql;
FLUSH PRIVILEGES;

-- Remove anonymous users
DELETE FROM user WHERE User='';

-- Remove remote root access
DELETE FROM user WHERE User='root' AND Host NOT IN ('localhost', '127.0.0.1', '::1');

-- Set root password
ALTER USER 'root'@'localhost' IDENTIFIED BY '${MYSQL_ROOT_PASSWORD}';

-- Create database
CREATE DATABASE IF NOT EXISTS \`${MYSQL_DATABASE}\` CHARACTER SET utf8 COLLATE utf8_general_ci;

-- Create user and grant privileges
CREATE USER IF NOT EXISTS \`${MYSQL_USER}\`@'%' IDENTIFIED BY '${MYSQL_PASSWORD}';
GRANT ALL PRIVILEGES ON \`${MYSQL_DATABASE}\`.* TO \`${MYSQL_USER}\`@'%';

-- Flush privileges
FLUSH PRIVILEGES;
EOF

    echo "=== MariaDB initialization completed ==="
else
    echo "=== MariaDB already initialized ==="
fi

echo "=== Starting MariaDB ==="
exec "$@"