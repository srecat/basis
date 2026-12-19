#!/bin/bash
set -euo pipefail

echo "=== Verifying Terraform State & Modules ==="

if terraform validate; then
    echo "✅ Configuration valid"
else
    echo "❌ Configuration invalid"
    exit 1
fi

if [ -f "modules/hello/main.tf" ]; then
    echo "✅ Module exists"
else
    echo "❌ Module missing"
    exit 1
fi

echo "✅ Terraform State & Modules check passed!"
