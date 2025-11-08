#!/bin/bash

# Aplicar configuración PHP
echo "upload_max_filesize = 128M" > /usr/local/etc/php/conf.d/custom.ini
echo "post_max_size = 128M" >> /usr/local/etc/php/conf.d/custom.ini
echo "memory_limit = 256M" >> /usr/local/etc/php/conf.d/custom.ini
echo "max_execution_time = 300" >> /usr/local/etc/php/conf.d/custom.ini
echo "max_input_time = 300" >> /usr/local/etc/php/conf.d/custom.ini

# Configurar variables de WordPress para wp-config.php
export WORDPRESS_CONFIG_EXTRA="
ini_set('upload_max_filesize', '128M');
ini_set('post_max_size', '128M');
ini_set('memory_limit', '256M');
ini_set('max_execution_time', 300);
ini_set('max_input_time', 300);
"

# Ejecutar el entrypoint original de WordPress
exec docker-entrypoint.sh "$@"