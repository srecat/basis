#!/bin/bash
set -euo pipefail

echo "=== Verifying iptables rules ==="

# Проверяем, что политика по умолчанию для INPUT — DROP
POLICY=$(iptables -L INPUT -n | grep "Chain INPUT" | awk '{print $4}' | tr -d ')')

if [ "$POLICY" = "DROP" ]; then
    echo "✅ Default policy is DROP"
else
    echo "❌ Default policy is NOT DROP (Current: $POLICY)"
    exit 1
fi

# Проверяем, что порт 22 (SSH) открыт
if iptables -L INPUT -n | grep -q "tcp dpt:22"; then
    echo "✅ SSH port (22) is allowed"
else
    echo "❌ SSH port is NOT allowed"
    exit 1
fi

echo "✅ All checks passed"
