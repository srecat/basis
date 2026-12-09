#!/bin/bash
set -euo pipefail

echo "=== Verifying NTP synchronization ==="

if timedatectl | grep -q "System clock synchronized: yes"; then
    echo "✅ System clock is synchronized"
else
    echo "❌ System clock is NOT synchronized"
    exit 1
fi

echo -e "\n=== Time Sources ==="
chronyc sources | grep -v "^210"
