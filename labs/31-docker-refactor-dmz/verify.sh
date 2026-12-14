#!/bin/bash
set -euo pipefail

echo "=== Verifying DMZ Refactor ==="

# Проверяем, что оба контейнера запущены
if docker ps | grep -q "dmz_web"; then
    echo "✅ Web container is running"
else
    echo "❌ Web container is not running"
    exit 1
fi

if docker ps | grep -q "dmz_ftp"; then
    echo "✅ FTP container is running"
else
    echo "❌ FTP container is not running"
    exit 1
fi

# Проверяем, что веб-сервер отвечает
if curl -s http://localhost | grep -q "DMZ Architecture in Docker"; then
    echo "✅ Web server is serving the correct page"
else
    echo "❌ Web server is not serving the correct page"
    exit 1
fi

echo "✅ All DMZ Refactor checks passed!"
