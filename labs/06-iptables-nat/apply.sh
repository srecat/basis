#!/bin/bash
set -euo pipefail

echo "=== Applying NAT rules ==="
sysctl -w net.ipv4.ip_forward=1 > /dev/null
iptables -t nat -F
iptables -t nat -A POSTROUTING -s 10.10.20.0/24 -o ens18 -j MASQUERADE
echo "✅ NAT rules applied successfully"
