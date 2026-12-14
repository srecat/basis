#!/bin/bash
set -euo pipefail

echo "=== Verifying Docker Capstone Stack ==="

# Проверяем, что все контейнеры запущены
for container in cap_nginx cap_app cap_db cap_redis; do
    if docker ps | grep -q "$container"; then
        echo "✅ Container $container is running"
    else
        echo "❌ Container $container is not running"
        exit 1
    fi
done

# Проверяем, что веб-сервер отвечает
if curl -s http://localhost:8080 | grep -q "Hello from Python Backend"; then
    echo "✅ Web stack is working"
else
    echo "❌ Web stack is not working"
    exit 1
fi

echo "✅ All Capstone Stack checks passed!"
