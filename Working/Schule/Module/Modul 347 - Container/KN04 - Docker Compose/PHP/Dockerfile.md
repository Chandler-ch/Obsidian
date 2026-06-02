#YAML #Docker #Code #Container
```yaml
FROM php:8.0-apache
WORKDIR /var/www/html
COPY db.php .
COPY info.php .
# Schafft die Connection
RUN docker-php-ext-install mysqli
# Enabled mysqli
RUN docker-php-ext-enable mysqli
EXPOSE 80
```