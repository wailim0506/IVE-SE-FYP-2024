FROM php:apache

# Install the MySQLi extension
RUN docker-php-ext-install mysqli

# Enable the MySQLi extension
RUN docker-php-ext-enable mysqli

# Install and enable curl extension
RUN apt-get update && apt-get install -y libcurl4-openssl-dev
RUN docker-php-ext-install curl
RUN docker-php-ext-enable curl

# Copy custom php.ini configuration to set upload limits
COPY php.ini /usr/local/etc/php/

# Create uploads directory and set permissions
RUN mkdir -p /var/www/html/uploads \
    && chown -R www-data:www-data /var/www/html/uploads \
    && chmod -R 777 /var/www/html/uploads
