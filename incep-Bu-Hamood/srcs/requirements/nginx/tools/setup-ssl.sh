#!/bin/sh

set -e

echo "=== Setting up SSL certificates ==="

# Create SSL directory if it doesn't exist
mkdir -p /etc/nginx/ssl

# Generate private key
openssl genrsa -out /etc/nginx/ssl/inception.key 2048

# Generate certificate signing request
openssl req -new -key /etc/nginx/ssl/inception.key -out /etc/nginx/ssl/inception.csr -subj "/C=AE/ST=Dubai/L=Dubai/O=42School/OU=Student/CN=*.42.fr"

# Generate self-signed certificate
openssl x509 -req -days 365 -in /etc/nginx/ssl/inception.csr -signkey /etc/nginx/ssl/inception.key -out /etc/nginx/ssl/inception.crt

# Set proper permissions
chmod 600 /etc/nginx/ssl/inception.key
chmod 644 /etc/nginx/ssl/inception.crt

# Clean up CSR file
rm /etc/nginx/ssl/inception.csr

echo "=== SSL certificates generated successfully ==="