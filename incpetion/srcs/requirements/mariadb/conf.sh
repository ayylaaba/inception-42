#!/bin/sh

sed -i 's/^bind-address\s*=.*/# &/' /etc/mysql/mariadb.conf.d/50-server.cnf

service mariadb start;
sleep 5
mariadb -e "CREATE DATABASE IF NOT EXISTS ayylaaba_database;"
mariadb -e "CREATE USER IF NOT EXISTS 'ayylaaba'@'%' IDENTIFIED BY '123';"
mariadb -e "GRANT ALL PRIVILEGES ON ayylaaba_database.* TO 'ayylaaba'@'%';"
mariadb -e "FLUSH PRIVILEGES;"
service mariadb stop;
mysqld