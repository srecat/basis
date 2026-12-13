#!/bin/bash
set -euo pipefail

echo "=== Verifying Dockerfile build ==="

if docker images | grep -q "my-nginx-app"; then
    echo "✅ Image my-nginx-app exists"
else
    echo "❌ Image my-nginx-app not found"
    exit 1
fi

if curl -s http://localhost:8080 | grep -q "Hello from Docker"; then
    echo "✅ Container is running and serving the correct page"
else
    echo "❌ Container is not serving the correct page"
    exit 1
fi

echo "✅ All Dockerfile checks passed!"
