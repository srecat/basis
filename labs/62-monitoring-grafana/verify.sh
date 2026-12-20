#!/bin/bash
set -euo pipefail
echo "=== Verifying Grafana ==="

if curl -s "http://localhost:3000/api/health" | grep -q "ok"; then
    echo "✅ Grafana is healthy"
else
    echo "❌ Grafana is not healthy"
    exit 1
fi

if curl -s "http://localhost:9090/-/ready" | grep -q "Prometheus"; then
    echo "✅ Prometheus is ready"
else
    echo "❌ Prometheus is not ready"
    exit 1
fi

echo "✅ Lab 62 checks passed!"
