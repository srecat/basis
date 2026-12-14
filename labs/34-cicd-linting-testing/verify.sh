#!/bin/bash
set -euo pipefail
echo "=== Verifying Linting & Testing ==="
if grep -q "flake8" .github/workflows/ci.yml && grep -q "shellcheck" .github/workflows/ci.yml; then
    echo "✅ Workflow includes linters"
else
    echo "❌ Linters not found in workflow"
    exit 1
fi
echo "✅ CI/CD Linting & Testing check passed!"
