#!/bin/bash
set -euo pipefail

echo "=== Verifying Ansible Vault ==="

if head -1 secrets.yml | grep -q "ANSIBLE_VAULT"; then
    echo "✅ secrets.yml is encrypted"
else
    echo "❌ secrets.yml is NOT encrypted"
    exit 1
fi

if ssh gate "test -f /tmp/vault_test.txt"; then
    echo "✅ Vault test file exists on gate"
else
    echo "❌ Vault test file missing on gate"
    exit 1
fi

echo "✅ Ansible Vault check passed!"
