#!/bin/sh
# Runs after 50-laravel-automations.sh, whose "php artisan optimize" runs as
# root and writes root-owned compiled views and caches. Hand them back to
# www-data (php-fpm, queue worker and scheduler all run as www-data), otherwise
# renders fail with "touch(): Utime failed: Operation not permitted".
chown -R www-data:www-data /var/www/html/storage/framework /var/www/html/bootstrap/cache
echo "[larapaper] Compiled views and caches owned by www-data"
