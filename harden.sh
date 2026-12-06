#!/usr/bin/env bash
set -euo pipefail

echo "[1/5] Systempakete aktualisieren und automatische Sicherheitsupdates aktivieren..."
sudo apt update && sudo apt upgrade -y
sudo apt install -y unattended-upgrades
sudo dpkg-reconfigure -f noninteractive unattended-upgrades

echo "[2/5] UFW Firewall konfigurieren..."
sudo ufw allow 22/tcp
sudo ufw --force enable

echo "[3/5] Pruefe hinterlegten SSH-Key..."
if [ ! -s "$HOME/.ssh/authorized_keys" ]; then
  echo "Abbruch: Kein SSH-Key in ~/.ssh/authorized_keys gefunden. Passwort-Login bleibt aktiv."
  exit 1
fi

echo "[4/5] SSH-Passwort-Authentifizierung deaktivieren..."
sudo sed -i 's/^#\?PasswordAuthentication.*/PasswordAuthentication no/' /etc/ssh/sshd_config
sudo sed -i 's/^#\?KbdInteractiveAuthentication.*/KbdInteractiveAuthentication no/' /etc/ssh/sshd_config
sudo sshd -t
sudo systemctl restart ssh

echo "[5/5] Fail2Ban installieren und aktivieren..."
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
