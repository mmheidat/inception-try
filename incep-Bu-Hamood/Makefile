# Variables
LOGIN = $(shell whoami)
DATA_PATH = /home/$(LOGIN)/data
COMPOSE_FILE = srcs/docker-compose.yml
ENV_FILE = srcs/.env

# Colors
GREEN = \033[0;32m
YELLOW = \033[0;33m
RED = \033[0;31m
NC = \033[0m # No Color

.PHONY: all build up down clean fclean re logs ps help volumes network

# Default target
all: build up

# Build all images
build:
	@echo "$(YELLOW)Building Docker images...$(NC)"
	@mkdir -p $(DATA_PATH)/wordpress
	@mkdir -p $(DATA_PATH)/mariadb
	@docker-compose -f $(COMPOSE_FILE) --env-file $(ENV_FILE) build

# Start all services
up: build
	@echo "$(GREEN)Starting services...$(NC)"
	@docker-compose -f $(COMPOSE_FILE) --env-file $(ENV_FILE) up -d

# Stop all services
down:
	@echo "$(RED)Stopping services...$(NC)"
	@docker-compose -f $(COMPOSE_FILE) --env-file $(ENV_FILE) down

# Stop and remove containers, networks, images
clean: down
	@echo "$(RED)Cleaning containers and networks...$(NC)"
	@docker system prune -f

# Complete cleanup including volumes
fclean: down
	@echo "$(RED)Complete cleanup...$(NC)"
	@docker system prune -af --volumes
	@docker volume rm $$(docker volume ls -q) 2>/dev/null || true
	@sudo rm -rf $(DATA_PATH) 2>/dev/null || true

# Restart everything
re: fclean all

# Show logs
logs:
	@docker-compose -f $(COMPOSE_FILE) --env-file $(ENV_FILE) logs -f

# Show container status
ps:
	@docker-compose -f $(COMPOSE_FILE) --env-file $(ENV_FILE) ps

# Show volumes
volumes:
	@echo "$(YELLOW)Docker volumes:$(NC)"
	@docker volume ls

# Show networks
network:
	@echo "$(YELLOW)Docker networks:$(NC)"
	@docker network ls

# Help
help:
	@echo "Available commands:"
	@echo "  $(GREEN)make$(NC) or $(GREEN)make all$(NC)     - Build and start all services"
	@echo "  $(GREEN)make build$(NC)         - Build all Docker images"
	@echo "  $(GREEN)make up$(NC)            - Start all services"
	@echo "  $(GREEN)make down$(NC)          - Stop all services"
	@echo "  $(GREEN)make clean$(NC)         - Stop services and clean containers/networks"
	@echo "  $(GREEN)make fclean$(NC)        - Complete cleanup including volumes"
	@echo "  $(GREEN)make re$(NC)            - Restart everything (fclean + all)"
	@echo "  $(GREEN)make logs$(NC)          - Show service logs"
	@echo "  $(GREEN)make ps$(NC)            - Show container status"
	@echo "  $(GREEN)make volumes$(NC)       - Show Docker volumes"
	@echo "  $(GREEN)make network$(NC)       - Show Docker networks"