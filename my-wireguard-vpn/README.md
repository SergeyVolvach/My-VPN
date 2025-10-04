# My WireGuard VPN

Простой проект для установки и запуска VPN на WireGuard.

## Установка

На сервере Ubuntu/Debian:
```bash
git clone https://github.com/username/my-wireguard-vpn.git
cd my-wireguard-vpn
sudo ./install.sh
```

## Настройка клиента

1. Сгенерируйте ключи клиента:
```bash
wg genkey | tee client_private.key | wg pubkey > client_public.key
```

2. Отредактируйте `configs/client.conf`:
- `<client_private_key_here>` → ваш приватный ключ клиента.
- `<server_public_key_here>` → публичный ключ сервера.
- `<server_ip>` → IP или домен сервера.

3. Импортируйте конфигурацию в приложение WireGuard на клиенте.

## Лицензия
MIT License
