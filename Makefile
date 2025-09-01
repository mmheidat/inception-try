DATA_DIR = /goinfre/$(USER)/data

all: up logs

up:
	mkdir -p $(DATA_DIR)/mariadb
	mkdir -p $(DATA_DIR)/wordpress
	cd srcs && docker compose up -d

down:
	cd srcs && docker compose down

build:
	cd srcs && docker compose build

clean: down
	-@docker rmi -f $$(docker images -q) || true

re: clean up

logs:
	cd srcs && docker compose logs -f

fclean:
	-@yes | docker system prune -a --volumes
	-@rm -rf $(DATA_DIR)

.PHONY: up down build clean re logs fclean
