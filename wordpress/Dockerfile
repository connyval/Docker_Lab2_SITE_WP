# EN BASE A IMAGEN DE WORDPRESS
FROM wordpress:latest

# corre script docker-php-ext-install 
# ademas de instalar las extensiones PHP adicionales ( mysqli, pdo, pdo_mysql)
RUN docker-php-ext-install mysqli pdo pdo_mysql

# Copiar configuración PHP.ini personalizada para aumentar limites de subida y tiempo de ejecucion
COPY php.ini /usr/local/etc/php/conf.d/custom.ini

# Copiar script de entrada personalizado, para asegurar las variables de entorno
COPY entrypoint.sh /usr/local/bin/
RUN chmod +x /usr/local/bin/entrypoint.sh

# Usar script personalizado como entrypoint
ENTRYPOINT ["/usr/local/bin/entrypoint.sh"]
CMD ["apache2-foreground"]

# Exponer el puerto 80
EXPOSE 80