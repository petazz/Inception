.PHONY: all build up down clean re logs status

all: build up

build:
	@mkdir -p /home/${USER}/data
	@cd srcs && docker-compose build

up: 
	@cd srcs && docker-compose up -d
	@echo "Inception running at https://${USER}.42.fr"

down:
	@cd srcs && docker-compose down

clean:
	@cd srcs && docker-compose down -v
	@docker system prune -f

re: down build up

logs:
	@cd srcs && docker-compose logs -f

status:
	@cd srcs && docker-compose ps
