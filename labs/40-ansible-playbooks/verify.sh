#!/bin/bash
set -euo pipefail

echo "=== Verifying Ansible Playbooks (Nginx) ==="

for host in gate dmz lan; do
    if ssh "$host" "systemctl is-active nginx" | grep -q "active"; then
        echo "✅ Nginx is active on $host"
    else
        echo "❌ Nginx is NOT active on $host"
        exit 1
    fi
done

echo "✅ Ansible Playbooks check passed!"
