#!/bin/bash
set -euo pipefail

echo "=== Verifying Ansible Basics ==="

if ! command -v ansible &> /dev/null; then
    echo "❌ Ansible is not installed"
    exit 1
fi
echo "✅ Ansible is installed"

if ! ansible -i inventory.ini all -m ping | grep -q "SUCCESS"; then
    echo "❌ Some servers are unreachable"
    exit 1
fi
echo "✅ All servers are reachable via Ansible"

for host in gate dmz lan; do
    if ssh "$host" "test -f /tmp/ansible_test.txt"; then
        echo "✅ Marker file exists on $host"
    else
        echo "❌ Marker file missing on $host"
        exit 1
    fi
done

echo "✅ Ansible Basics check passed!"
