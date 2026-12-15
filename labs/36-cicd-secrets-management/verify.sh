#!/bin/bash
set -euo pipefail
echo "=== Verifying Secrets Management ==="
if grep -q "gitleaks" .github/workflows/ci.yml; then
    echo "✅ Gitleaks secret scanner is configured"
else
    echo "❌ Gitleaks not found"
    exit 1
fi
if grep -q "secrets\." .github/workflows/ci.yml; then
    echo "✅ Workflow uses GitHub secrets"
else
    echo "❌ No secrets usage found"
    exit 1
fi
echo "✅ Secrets Management check passed!"
