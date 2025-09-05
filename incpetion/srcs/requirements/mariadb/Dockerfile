FROM debian:bullseye

RUN apt-get update -y && apt-get upgrade && apt-get install mariadb-server -y

COPY conf.sh /

RUN chmod +x conf.sh

EXPOSE 3306

CMD ["./conf.sh"]
