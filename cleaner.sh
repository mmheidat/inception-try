#!/bin/bash

echo "⚠️ WARNING: This will remove ALL Docker containers, images, and volumes!"
read -p "Are you sure? (y/N): " confirm

if [[ "$confirm" != "y" && "$confirm" != "Y" ]]; then
    echo "❌ Aborted."
    exit 1
fi

# Stop all running containers
echo "🛑 Stopping all containers..."
docker stop $(docker ps -q) 2>/dev/null

# Remove all containers
echo "🗑 Removing all containers..."
docker rm $(docker ps -a -q) 2>/dev/null

# Remove all images
echo "🖼 Removing all images..."
docker rmi $(docker images -q) -f 2>/dev/null

# Remove all volumes
echo "📦 Removing all volumes..."
docker volume rm $(docker volume ls -q) 2>/dev/null

# Remove unused networks
echo "🌐 Removing unused networks..."
docker network prune -f

echo "✅ Cleanup complete!"
