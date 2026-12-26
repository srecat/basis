#!/bin/bash
set -euo pipefail

echo "=== Verifying Extra-01: Infra Audit ==="

if [ ! -f infra-inventory.md ]; then
  echo "❌ infra-inventory.md missing"
  exit 1
fi

if grep -q "## Hosts" infra-inventory.md && grep -q "## Open Ports" infra-inventory.md && grep -q "## Monitoring targets" infra-inventory.md; then
  echo "✅ Inventory has key sections"
else
  echo "❌ Inventory incomplete"
  exit 1
fi

echo "✅ Extra-01 passed"
