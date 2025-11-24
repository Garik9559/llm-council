# LLM Council - Docker Deployment Guide

## 🐳 Quick Start with Docker

### Prerequisites
- Docker Desktop for Mac (includes Docker Compose)
- OpenRouter API key

### Installation

1. **Install Docker Desktop for Mac**
   ```bash
   # Download from: https://www.docker.com/products/docker-desktop
   # Or install via Homebrew:
   brew install --cask docker
   ```

2. **Clone and configure**
   ```bash
   git clone <repository-url>
   cd llm-council

   # Create .env file with your API key
   cp .env.example .env
   # Edit .env and add your OPENROUTER_API_KEY
   ```

3. **Run with Docker Compose**

   **Development mode** (with hot reload):
   ```bash
   docker-compose up
   ```

   **Production mode** (optimized):
   ```bash
   docker-compose -f docker-compose.prod.yml up -d
   ```

4. **Access the application**
   - Development: http://localhost:5173
   - Production: http://localhost

### Docker Commands Reference

```bash
# Start services
docker-compose up -d

# View logs
docker-compose logs -f

# Stop services
docker-compose down

# Rebuild after code changes
docker-compose up --build

# Stop and remove everything (including volumes)
docker-compose down -v

# View running containers
docker ps

# Enter backend container shell
docker exec -it llm-council-backend sh

# Enter frontend container shell
docker exec -it llm-council-frontend sh
```

### Development vs Production

**Development mode** (`docker-compose.yml`):
- Hot reload enabled for both backend and frontend
- Source code mounted as volumes
- Frontend on port 5173 (Vite dev server)
- Suitable for active development

**Production mode** (`docker-compose.prod.yml`):
- Optimized multi-stage build for frontend
- Static files served via Nginx
- No source code volumes (immutable containers)
- Frontend on port 80
- Smaller image sizes
- Better performance

### Customization

**Change ports:**
Edit `docker-compose.yml` or `docker-compose.prod.yml`:
```yaml
ports:
  - "8080:8001"  # Change 8080 to your preferred port
```

**Change council models:**
Edit `backend/config.py` and rebuild:
```bash
docker-compose up --build
```

**Persistent data:**
Conversations are stored in `./data` directory, which is mounted as a volume.

### Troubleshooting

**Port already in use:**
```bash
# Find what's using the port
lsof -i :8001
lsof -i :5173

# Change ports in docker-compose.yml
```

**Permission issues with data directory:**
```bash
mkdir -p data/conversations
chmod -R 777 data/
```

**Backend can't connect to OpenRouter:**
- Check your `.env` file has correct API key
- Restart containers: `docker-compose restart`

**Frontend can't connect to backend:**
- Make sure both containers are on the same network
- Check logs: `docker-compose logs backend`

**Rebuild from scratch:**
```bash
docker-compose down -v
docker-compose build --no-cache
docker-compose up
```

### Network Architecture

In Docker Compose setup:
```
┌─────────────────────────────────────┐
│  Docker Network: llm-council-network│
│                                     │
│  ┌──────────┐      ┌──────────┐   │
│  │ Frontend │─────▶│ Backend  │   │
│  │  :5173   │      │  :8001   │   │
│  └──────────┘      └──────────┘   │
│       │                  │         │
└───────┼──────────────────┼─────────┘
        │                  │
    Host:5173          Host:8001
```

### Cleanup

Remove all LLM Council containers, images, and volumes:
```bash
# Stop and remove containers
docker-compose down -v

# Remove images
docker rmi llm-council-backend llm-council-frontend

# Clean up unused Docker resources
docker system prune -a
```

## 📦 Manual Docker Build

If you prefer to build images manually:

```bash
# Build backend
docker build -f Dockerfile.backend -t llm-council-backend .

# Build frontend (dev)
docker build -f Dockerfile.frontend -t llm-council-frontend .

# Build frontend (prod)
docker build -f Dockerfile.frontend.prod -t llm-council-frontend-prod .

# Run backend
docker run -d \
  --name llm-council-backend \
  -p 8001:8001 \
  -e OPENROUTER_API_KEY=your-key \
  -v $(pwd)/data:/app/data \
  llm-council-backend

# Run frontend
docker run -d \
  --name llm-council-frontend \
  -p 5173:5173 \
  --link llm-council-backend:backend \
  llm-council-frontend
```

## 🚀 Deployment to Cloud

These Docker files are ready for deployment to:
- AWS ECS/Fargate
- Google Cloud Run
- Azure Container Instances
- DigitalOcean App Platform
- Heroku
- Railway
- Fly.io

Configure environment variables and persistent storage according to your cloud provider's documentation.
