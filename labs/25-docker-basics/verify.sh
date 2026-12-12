#!/bin/bash
set -euo pipefail

echo "=== Verifying Docker Basics ==="

# Проверяем, что Docker установлен
if ! command -v docker &> /dev/null; then
    echo "❌ Docker is not installed"
    exit 1
fi
echo "✅ Docker is installed"

# Проверяем, что Docker демон запущен
if ! docker info &> /dev/null; then
    echo "❌ Docker daemon is not running"
    exit 1
fi
echo "✅ Docker daemon is running"

# Запускаем тестовый контейнер
echo "-> Running test container..."
docker run --rm hello-world > /dev/null
echo "✅ Successfully ran hello-world container"

echo "✅ All Docker checks passed!"
