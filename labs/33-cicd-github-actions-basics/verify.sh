#!/bin/bash
set -euo pipefail
echo "=== Verifying GitHub Actions ==="
if [ -f ".github/workflows/ci.yml" ]; then
    echo "✅ Workflow file exists"
else
    echo "❌ Workflow file not found"
    exit 1
fi
echo "✅ GitHub Actions check passed!"
