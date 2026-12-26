#!/bin/bash
set -euo pipefail

OUT="infra-inventory.md"
echo "# Infrastructure Inventory" > "$OUT"
echo "" >> "$OUT"

echo "## Hosts" >> "$OUT"
for h in gate dmz lan k3sm k3sw1 k3sw2 admin; do
  ip=$(getent hosts "$h" | awk '{print $1}' | head -1)
  echo "- $h: ${ip:-?}" >> "$OUT"
done

echo "" >> "$OUT"
echo "## Open Ports (nmap, quick)" >> "$OUT"
if command -v nmap &>/dev/null; then
  timeout 30 nmap -T4 -F 10.10.20.1 10.10.20.2 10.10.20.3 10.10.20.30 10.10.20.31 10.10.20.32 10.10.20.100 >> "$OUT" 2>&1 || echo "nmap timeout/skipped" >> "$OUT"
else
  echo "nmap not installed" >> "$OUT"
fi

echo "" >> "$OUT"
echo "## systemd units (admin)" >> "$OUT"
systemctl list-units --type=service --state=running --no-pager | head -30 >> "$OUT"

echo "" >> "$OUT"
echo "## Docker containers (admin)" >> "$OUT"
docker ps -a --format 'table {{.Names}}\t{{.Image}}\t{{.Status}}\t{{.Ports}}' >> "$OUT" 2>&1 || true

echo "" >> "$OUT"
echo "## Users with sudo" >> "$OUT"
getent group sudo >> "$OUT"

echo "" >> "$OUT"
echo "## Monitoring targets" >> "$OUT"
timeout 5 curl -s http://localhost:9090/api/v1/targets | python3 -c "import sys,json; d=json.load(sys.stdin); [print(t['labels'].get('instance'), t['health']) for t in d['data']['activeTargets']]" >> "$OUT" 2>&1 || echo "prometheus not reachable" >> "$OUT"

echo "✅ Inventory saved to $OUT"
