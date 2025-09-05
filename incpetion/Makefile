up :
	docker-compose -f srcs/docker-compose.yml up -d
down :
	docker-compose -f srcs/docker-compose.yml down
build :
	docker-compose -f srcs/docker-compose.yml build
ps :
	docker-compose -f srcs/docker-compose.yml ps -a
images :
	docker-compose -f srcs/docker-compose.yml images
image :
	docker-compose -f srcs/docker-compose.yml down --rmi all
clean : 
	rm -rf /home/ayylaaba/data/wordpress/*
	sudo rm -rf /home/ayylaaba/data/mariadb/*