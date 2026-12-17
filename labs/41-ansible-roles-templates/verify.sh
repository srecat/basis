#!/bin/bash
set -euo pipefail

echo "=== Verifying Ansible Roles & Templates ==="

if [ ! -d "roles/nginx" ]; then
    echo "❌ Role directory missing"
    exit 1
fi
echo "✅ Role directory exists"

if ansible-playbook -i inventory.ini site.yml | grep -q "failed=0"; then
    echo "✅ Playbook executed without failures"
else
    echo "❌ Playbook failed"
    exit 1
fi

if ssh gate "systemctl is-active nginx" | grep -q "active"; then
    echo "✅ Nginx active on gate"
else
    echo "❌ Nginx not active"
    exit 1
fi

echo "✅ Ansible Roles & Templates check passed!"
