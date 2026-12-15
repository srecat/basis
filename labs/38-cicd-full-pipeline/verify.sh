#!/bin/bash
set -euo pipefail
echo "=== Verifying Full Pipeline ==="
if grep -q "notify" .github/workflows/ci.yml && grep -q "telegram-action" .github/workflows/ci.yml; then
    echo "✅ Telegram notification is configured"
else
    echo "❌ Telegram notification not found"
    exit 1
fi
echo "✅ Full Pipeline check passed!"
