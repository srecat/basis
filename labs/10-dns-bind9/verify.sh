#!/bin/bash
set -euo pipefail
echo "=== Verifying DNS ==="
if dig @localhost dmz.hlab.lan | grep -q "10.10.20.2"; then
    echo "✅ DNS resolves dmz.hlab.lan"
else
    echo "❌ Failed to resolve dmz.hlab.lan"
    exit 1
fi
