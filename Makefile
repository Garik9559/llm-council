.PHONY: help install dev docker docker-prod stop logs clean rebuild

help:
	@echo "LLM Council - Available Commands"
	@echo ""
	@echo "Local Development:"
	@echo "  make install      - Install dependencies (native)"
	@echo "  make dev          - Start development servers (native)"
	@echo ""
	@echo "Docker:"
	@echo "  make docker       - Start with Docker (development mode)"
	@echo "  make docker-prod  - Start with Docker (production mode)"
	@echo "  make stop         - Stop Docker containers"
	@echo "  make logs         - View Docker logs"
	@echo "  make rebuild      - Rebuild and restart containers"
	@echo ""
	@echo "Cleanup:"
	@echo "  make clean        - Remove containers, images, and volumes"
	@echo ""

# Native installation
install:
	@echo "Installing backend dependencies..."
	uv sync
	@echo "Installing frontend dependencies..."
	cd frontend && npm install
	@echo "✅ Dependencies installed!"

# Native development
dev:
	@echo "Starting development servers..."
	@./start.sh

# Docker development mode
docker:
	@echo "Starting Docker containers (development mode)..."
	docker-compose up --build

# Docker production mode
docker-prod:
	@echo "Starting Docker containers (production mode)..."
	docker-compose -f docker-compose.prod.yml up --build -d
	@echo "✅ Running in production mode!"
	@echo "   Frontend: http://localhost"
	@echo "   Backend:  http://localhost:8001"

# Stop containers
stop:
	@echo "Stopping containers..."
	@docker-compose down || docker-compose -f docker-compose.prod.yml down
	@echo "✅ Containers stopped"

# View logs
logs:
	@docker-compose logs -f

# Rebuild containers
rebuild:
	@echo "Rebuilding containers..."
	@docker-compose down
	@docker-compose build --no-cache
	@docker-compose up -d
	@echo "✅ Containers rebuilt and started!"

# Clean up everything
clean:
	@echo "⚠️  This will remove all containers, images, and volumes!"
	@read -p "Are you sure? [y/N] " -n 1 -r; \
	echo; \
	if [[ $$REPLY =~ ^[Yy]$$ ]]; then \
		docker-compose down -v; \
		docker-compose -f docker-compose.prod.yml down -v; \
		docker rmi llm-council-backend llm-council-frontend llm-council-frontend-prod 2>/dev/null || true; \
		echo "✅ Cleaned up!"; \
	fi
