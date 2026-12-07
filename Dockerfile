FROM php:8.3-apache
RUN apt-get update && apt-get install -y --no-install-recommends iputils-ping && rm -rf /var/lib/apt/lists/*
RUN docker-php-ext-install pdo_mysql
RUN php -r 'exit(extension_loaded("pdo_sqlite") ? 0 : 1);'
COPY src/ /var/www/html/
COPY docker/development.ini /usr/local/etc/php/conf.d/zz-development.ini
COPY docker/uploads.conf /etc/apache2/conf-available/svwa-uploads.conf
RUN mkdir -p /var/www/html/uploads && chown www-data:www-data /var/www/html/uploads
RUN mkdir -p /var/lib/svwa-reset && chown www-data:www-data /var/lib/svwa-reset && chmod 700 /var/lib/svwa-reset
RUN mkdir -p /var/lib/svwa-reports && chown www-data:www-data /var/lib/svwa-reports && chmod 700 /var/lib/svwa-reports
RUN printf 'ServerName localhost\n' > /etc/apache2/conf-available/servername.conf && a2enconf servername svwa-uploads
EXPOSE 80
