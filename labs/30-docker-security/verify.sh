#!/bin/bash
set -euo pipefail

echo "=== Verifying Docker Security ==="

# Проверяем, что контейнер запущен
if ! docker ps | grep -q "my-secure-app"; then
    echo "❌ Container my-secure-app is not running"
    exit 1
fi
echo "✅ Container is running"

# Проверяем, что контейнер работает не от root
USER=$(docker exec my-secure-app whoami)
if [ "$USER" = "appuser" ]; then
    echo "✅ Container runs as non-root user: $USER"
else
    echo "❌ Container runs as root: $USER"
    exit 1
fi

# Проверяем, что приложение отвечает
if curl -s http://localhost:8081 | grep -q "app.py"; then
    echo "✅ Application is responding"
else
    echo "❌ Application is not responding"
    exit 1
fi

echo "✅ All Docker Security checks passed!"
