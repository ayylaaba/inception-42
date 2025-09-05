#!/bin/sh

# sleep 10

sed -i 's#listen = /run/php/php7.4-fpm.sock#listen = wordpress:9000#' /etc/php/7.4/fpm/pool.d/www.conf

wget https://raw.githubusercontent.com/wp-cli/builds/gh-pages/phar/wp-cli.phar

chmod +x wp-cli.phar

mv wp-cli.phar /usr/local/bin/wp

cd /var/www/wordpress

mv wp-config-sample.php wp-config.php

sed -i "s/'votre_nom_de_bdd'/'$SQL_DATABASE'/g" wp-config.php
sed -i "s/'votre_utilisateur_de_bdd'/'$SQL_USER'/g" wp-config.php
sed -i "s/'votre_mdp_de_bdd'/'$SQL_DB_PASSWORD'/g" wp-config.php
sed -i "s/'localhost'/'$db_host'/g" wp-config.php

wp core install --url=ayylaaba.42.fr --title=Inception --admin_user=ayylaaba --admin_password=123 --admin_email=ayylaaba@gmail.com --allow-root

wp user create user user@gmail.com --role=author --user_pass=abc --allow-root

php-fpm7.4 -F
