#!/usr/bin/env bash
set -euo pipefail

echo "=== Verifying Extra-02: Docker Swarm ==="

# 1. Swarm active
if ! docker info 2>/dev/null | grep -q "Swarm: active"; then
  echo "❌ Swarm is not active"
  exit 1
fi
echo "✅ Swarm is active"

# 2. At least 2 nodes Ready
NODES=$(docker node ls --format '{{.Status}}' | grep -c Ready || true)
if [ "$NODES" -lt 2 ]; then
  echo "❌ Need at least 2 Ready nodes, got $NODES"
  exit 1
fi
echo "✅ $NODES nodes Ready"

# 3. Service web exists and replicas match desired
REPLICAS=$(docker service ls --filter name=web --format '{{.Replicas}}' || true)
if [ -z "$REPLICAS" ]; then
  echo "❌ Service 'web' not found"
  exit 1
fi
if [[ "$REPLICAS" != */* ]] || [ "${REPLICAS%%/*}" != "${REPLICAS##*/}" ]; then
  echo "❌ Service 'web' replicas not converged: $REPLICAS"
  exit 1
fi
echo "✅ Service 'web' replicas: $REPLICAS"

# 4. HTTP check
if ! curl -fsS --max-time 3 http://localhost:8080 | grep -q "Welcome to nginx"; then
  echo "❌ HTTP check failed on :8080"
  exit 1
fi
echo "✅ HTTP :8080 returns nginx"

echo "✅ Extra-02 passed"
