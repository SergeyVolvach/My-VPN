#!/bin/bash
# Простая установка WireGuard VPN
# Автор: ChatGPT
# Лицензия: MIT

set -e

echo "=== Обновление системы ==="
apt update && apt upgrade -y

echo "=== Установка WireGuard ==="
apt install -y wireguard qrencode iptables-persistent

echo "=== Генерация ключей ==="
umask 077
wg genkey | tee server_private.key | wg pubkey > server_public.key

SERVER_PRIV_KEY=$(cat server_private.key)
SERVER_PUB_KEY=$(cat server_public.key)

echo "=== Создание конфигурации сервера ==="
mkdir -p /etc/wireguard
cat > /etc/wireguard/wg0.conf <<EOL
[Interface]
Address = 10.0.0.1/24
ListenPort = 51820
PrivateKey = $SERVER_PRIV_KEY
PostUp = iptables -t nat -A POSTROUTING -o eth0 -j MASQUERADE; iptables -A FORWARD -i wg0 -j ACCEPT
PostDown = iptables -t nat -D POSTROUTING -o eth0 -j MASQUERADE; iptables -D FORWARD -i wg0 -j ACCEPT
SaveConfig = true
EOL

echo "=== Включение IP Forwarding ==="
sysctl -w net.ipv4.ip_forward=1
echo "net.ipv4.ip_forward=1" >> /etc/sysctl.conf

echo "=== Запуск WireGuard ==="
systemctl enable wg-quick@wg0
systemctl start wg-quick@wg0

echo "=== Сервер WireGuard установлен ==="
echo "Server Public Key: $SERVER_PUB_KEY"
echo "Сервер настроен. Добавьте клиента в /etc/wireguard/wg0.conf"
