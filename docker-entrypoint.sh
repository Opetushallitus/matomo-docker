#!/bin/sh
set -e

envsubst </var/www/html/config/config.ini.php.template >/var/www/html/config/config.ini.php
rm /var/www/html/config/config.ini.php.template
exec /entrypoint.sh "$@"
