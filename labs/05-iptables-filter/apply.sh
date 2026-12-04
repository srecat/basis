#!/bin/bash
set -euo pipefail

echo "=== Applying iptables rules ==="

# Очищаем все существующие правила
iptables -F
iptables -X

# 1. Разрешаем локальный интерфейс (loopback)
iptables -A INPUT -i lo -j ACCEPT

# 2. Разрешаем SSH (порт 22), иначе потеряем доступ!
iptables -A INPUT -p tcp --dport 22 -j ACCEPT

# 3. Разрешаем уже установленные соединения
iptables -A INPUT -m conntrack --ctstate ESTABLISHED,RELATED -j ACCEPT

# 4. Разрешаем ICMP (Ping)
iptables -A INPUT -p icmp -j ACCEPT

# 5. Политика по умолчанию: всё, что не разрешено — ЗАПРЕЩЕНО
iptables -P INPUT DROP
iptables -P FORWARD DROP
iptables -P OUTPUT ACCEPT

echo "✅ Rules applied successfully"
