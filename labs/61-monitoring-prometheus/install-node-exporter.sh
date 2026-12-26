#!/usr/bin/env bash
set -euo pipefail

VERSION="1.8.2"
ARCH="linux-amd64"
URL="https://github.com/prometheus/node_exporter/releases/download/v${VERSION}/node_exporter-${VERSION}.${ARCH}.tar.gz"
TMP="/tmp/node_exporter.tar.gz"

if [ -x /usr/local/bin/node_exporter ]; then
  echo "node_exporter already installed: $(/usr/local/bin/node_exporter --version 2>&1 | head -1)"
else
  echo "Downloading node_exporter ${VERSION}..."
  if ! curl -fsSL -o "$TMP" "$URL"; then
    echo "Download failed (geoblock?). Try manual delivery via Windows+VPN+scp."
    exit 1
  fi
  tar -xzf "$TMP" -C /tmp/
  mv "/tmp/node_exporter-${VERSION}.${ARCH}/node_exporter" /usr/local/bin/
  chmod +x /usr/local/bin/node_exporter
  rm -rf "/tmp/node_exporter-${VERSION}.${ARCH}" "$TMP"
fi

cat > /etc/systemd/system/node_exporter.service <<'UNIT'
[Unit]
Description=Prometheus Node Exporter
After=network.target

[Service]
User=nobody
Group=nogroup
Type=simple
ExecStart=/usr/local/bin/node_exporter

[Install]
WantedBy=multi-user.target
UNIT

systemctl daemon-reload
systemctl enable --now node_exporter
systemctl is-active node_exporter
