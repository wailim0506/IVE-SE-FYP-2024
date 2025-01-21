# Use the official PHP image with Apache
FROM php:apache

# Install the MySQLi extension
RUN docker-php-ext-install mysqli

# Enable the MySQLi extension
RUN docker-php-ext-enable mysqli

# Copy custom php.ini configuration to set upload limits
COPY php.ini /usr/local/etc/php/

# Create uploads directory and set permissions
RUN mkdir -p /var/www/html/uploads \
    && chown -R www-data:www-data /var/www/html/uploads \
    && chmod -R 777 /var/www/html/uploads
