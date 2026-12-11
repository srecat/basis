#!/bin/bash
set -euo pipefail

echo "=== Verifying DMZ Architecture ==="

# 1. Проверка доступности узлов
echo "-> Checking connectivity..."
ping -c 1 -W 2 10.10.20.1 > /dev/null && echo "✅ gate (10.10.20.1) is up" || { echo "❌ gate is down"; exit 1; }
ping -c 1 -W 2 10.10.20.2 > /dev/null && echo "✅ dmz (10.10.20.2) is up" || { echo "❌ dmz is down"; exit 1; }
ping -c 1 -W 2 10.10.20.3 > /dev/null && echo "✅ lan (10.10.20.3) is up" || { echo "❌ lan is down"; exit 1; }

# 2. Проверка DNS
echo "-> Checking DNS (BIND9) on lan..."
if dig @10.10.20.3 dmz.hlab.lan | grep -q "10.10.20.2"; then
    echo "✅ DNS resolves dmz.hlab.lan"
else
    echo "❌ DNS failed to resolve"
    exit 1
fi

# 3. Проверка Samba
echo "-> Checking Samba on lan..."
if smbclient -L 10.10.20.3 -U kura%12345 2>/dev/null | grep -q "public"; then
    echo "✅ Samba public share is available"
else
    echo "❌ Samba share not found (check password)"
fi

echo "✅ Architecture verification complete!"
