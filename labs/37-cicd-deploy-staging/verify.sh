#!/bin/bash
set -euo pipefail
echo "=== Verifying Deploy to Staging ==="
if grep -q "deploy-staging" .github/workflows/ci.yml && grep -q "appleboy/ssh-action" .github/workflows/ci.yml; then
    echo "✅ CD deploy job is configured"
else
    echo "❌ CD deploy job not found"
    exit 1
fi
echo "✅ Deploy to Staging check passed!"
