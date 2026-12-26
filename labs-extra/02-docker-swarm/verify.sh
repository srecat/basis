#!/usr/bin/env bash
set -euo pipefail

echo "=== Verifying Extra-02: Docker Swarm ==="

if ! docker info 2>/dev/null | grep -q "Swarm: active"; then
  echo "FAIL: Swarm is not active"
  exit 1
fi
echo "OK: Swarm is active"

NODES=$(docker node ls --format '{{.Status}}' | grep -c Ready || true)
if [ "$NODES" -lt 2 ]; then
  echo "FAIL: need at least 2 Ready nodes, got $NODES"
  exit 1
fi
echo "OK: $NODES nodes Ready"

REPLICAS=$(docker service ls --filter name=web --format '{{.Replicas}}' || true)
if [ -z "$REPLICAS" ]; then
  echo "FAIL: service web not found"
  exit 1
fi
if [ "${REPLICAS%%/*}" != "${REPLICAS##*/}" ]; then
  echo "FAIL: service web replicas not converged: $REPLICAS"
  exit 1
fi
echo "OK: service web replicas: $REPLICAS"

if ! curl -fsS --max-time 3 http://localhost:8080 | grep -q "Welcome to nginx"; then
  echo "FAIL: HTTP check on :8080"
  exit 1
fi
echo "OK: HTTP :8080 returns nginx"

echo "PASS: Extra-02 passed"
