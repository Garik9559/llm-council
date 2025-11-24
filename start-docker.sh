#!/bin/bash

# LLM Council - Docker Start Script

set -e

echo "🐳 Starting LLM Council with Docker..."
echo ""

# Check if .env exists
if [ ! -f .env ]; then
    echo "⚠️  No .env file found!"
    echo "Creating .env from .env.example..."
    cp .env.example .env
    echo ""
    echo "❗ IMPORTANT: Edit .env and add your OPENROUTER_API_KEY"
    echo "   Get your key at: https://openrouter.ai/"
    echo ""
    read -p "Press Enter after you've added your API key to .env..."
fi

# Check if Docker is running
if ! docker info > /dev/null 2>&1; then
    echo "❌ Docker is not running!"
    echo "Please start Docker Desktop and try again."
    exit 1
fi

# Build and start containers
echo "Building and starting containers..."
docker-compose up --build

echo ""
echo "✅ LLM Council is running!"
echo "   Frontend: http://localhost:5173"
echo "   Backend:  http://localhost:8001"
echo ""
echo "Press Ctrl+C to stop"
