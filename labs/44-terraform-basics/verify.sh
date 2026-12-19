#!/bin/bash
set -euo pipefail

echo "=== Verifying Terraform Basics ==="

if ! command -v terraform &> /dev/null; then
    echo "❌ Terraform is not installed"
    exit 1
fi
echo "✅ Terraform is installed"

if terraform validate; then
    echo "✅ Terraform configuration is valid"
else
    echo "❌ Terraform configuration is invalid"
    exit 1
fi

echo "✅ Terraform Basics check passed!"
