FROM debian:bullseye

RUN apt-get update && apt-get upgrade && apt-get install -y wget

RUN apt-get update && apt-get upgrade

RUN apt-get install -y php7.4 php7.4-fpm php7.4-mysql mariadb-client

RUN wget https://fr.wordpress.org/wordpress-6.0-fr_FR.tar.gz -P /var/www

RUN cd /var/www && tar -xzf wordpress-6.0-fr_FR.tar.gz && rm wordpress-6.0-fr_FR.tar.gz

RUN	 chmod -R 777 /var/www/wordpress

COPY conf.sh /

RUN chmod +x conf.sh

RUN mkdir /run/php

EXPOSE 9000

CMD ["./conf.sh"]
