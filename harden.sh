#!/usr/bin/env bash
set -euo pipefail

echo "[1/4] Systempakete aktualisieren..."
sudo apt update && sudo apt upgrade -y

echo "[2/4] UFW Firewall konfigurieren..."
sudo ufw allow 22/tcp
sudo ufw --force enable

echo "[3/4] SSH-Passwort-Authentifizierung deaktivieren..."
sudo sed -i 's/^#\?PasswordAuthentication.*/PasswordAuthentication no/' /etc/ssh/sshd_config
sudo sed -i 's/^#\?KbdInteractiveAuthentication.*/KbdInteractiveAuthentication no/' /etc/ssh/sshd_config
sudo systemctl restart ssh

echo "[4/4] Fail2Ban installieren und aktivieren..."
sudo apt install -y fail2ban
sudo tee /etc/fail2ban/jail.local > /dev/null << 'JAIL'
[DEFAULT]
bantime  = 1h
findtime = 10m
maxretry = 5

[sshd]
enabled = true
port    = ssh
backend = systemd
JAIL
sudo systemctl enable --now fail2ban

echo "Hardening abgeschlossen."
