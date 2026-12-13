#!/bin/bash
set -euo pipefail

echo "=== Verifying Docker Compose ==="

# Проверяем, что контейнеры запущены
if docker ps | grep -q "my_web" && docker ps | grep -q "my_db"; then
    echo "✅ Containers my_web and my_db are running"
else
    echo "❌ Containers are not running"
    exit 1
fi

# Проверяем, что веб-сервер отвечает
if curl -s http://localhost:8080 | grep -q "Hello from Docker Compose"; then
    echo "✅ Web server is serving the correct page"
else
    echo "❌ Web server is not serving the correct page"
    exit 1
fi

echo "✅ All Docker Compose checks passed!"
