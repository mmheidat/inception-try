FROM alpine:3.19

# Install NGINX and OpenSSL
RUN apk update && apk upgrade && \
    apk add --no-cache \
    nginx \
    openssl \
    wget \
    && rm -rf /var/cache/apk/*

# Create necessary directories
RUN mkdir -p /var/www/html \
    && mkdir -p /etc/nginx/ssl \
    && mkdir -p /run/nginx \
    && chown -R nginx:nginx /var/www/html \
    && chown -R nginx:nginx /var/log/nginx \
    && chown -R nginx:nginx /run/nginx

# Copy NGINX configuration
COPY conf/nginx.conf /etc/nginx/nginx.conf

# Copy SSL setup script
COPY tools/setup-ssl.sh /usr/local/bin/setup-ssl.sh
RUN chmod +x /usr/local/bin/setup-ssl.sh

# Generate SSL certificates
RUN /usr/local/bin/setup-ssl.sh

# Change ownership of SSL certificates
RUN chown -R nginx:nginx /etc/nginx/ssl

# Set correct user
USER nginx

# Expose HTTPS port
EXPOSE 443

# Health check
HEALTHCHECK --interval=30s --timeout=10s --start-period=5s --retries=3 \
    CMD wget --quiet --tries=1 --spider https://localhost:443 || exit 1

# Start NGINX
CMD ["nginx", "-g", "daemon off;"]