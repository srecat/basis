#!/bin/bash
set -euo pipefail
echo "=== Verifying Docker Build & Push ==="
if grep -q "docker-build" .github/workflows/ci.yml && grep -q "docker/build-push-action" .github/workflows/ci.yml; then
    echo "✅ Workflow includes Docker build and push"
else
    echo "❌ Docker build step not found"
    exit 1
fi
echo "✅ Docker Build & Push check passed!"
