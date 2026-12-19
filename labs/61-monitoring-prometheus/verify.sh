#!/bin/bash
set -euo pipefail
echo "=== Verifying Prometheus + Node Exporter ==="

for host in 10.10.20.100 10.10.20.1 10.10.20.2 10.10.20.3; do
    if curl -s "http://${host}:9100/metrics" | grep -q "node_cpu_seconds_total"; then
        echo "✅ Node Exporter OK on $host"
    else
        echo "❌ Node Exporter DOWN on $host"
        exit 1
    fi
done

if curl -s "http://10.10.20.2:9090/-/ready" | grep -q "Prometheus"; then
    echo "✅ Prometheus is ready"
else
    echo "❌ Prometheus not ready"
    exit 1
fi

echo "✅ Lab 61 checks passed!"
