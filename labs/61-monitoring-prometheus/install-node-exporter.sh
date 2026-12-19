#!/bin/bash
set -euo pipefail

VERSION="1.8.2"
ARCH="linux-amd64"
URL="https://github.com/prometheus/node_exporter/releases/download/v${VERSION}/node_exporter-${VERSION}.${ARCH}.tar.gz"

echo "Downloading Node Exporter ${VERSION}..."
wget -q "${URL}" -O /tmp/node_exporter.tar.gz

echo "Extracting..."
tar -xzf /tmp/node_exporter.tar.gz -C /tmp/

echo "Installing..."
sudo mv /tmp/node_exporter-${VERSION}.${ARCH}/node_exporter /usr/local/bin/
sudo chmod +x /usr/local/bin/node_exporter

echo "Creating systemd service..."
sudo tee /etc/systemd/system/node_exporter.service > /dev/null << 'SERVICE'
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
SERVICE

sudo systemctl daemon-reload
sudo systemctl enable --now node_exporter

echo "✅ Node Exporter installed and running on :9100"
