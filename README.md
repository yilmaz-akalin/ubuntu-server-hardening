# Ubuntu Server Hardening & Baseline Setup

Automatisierte Grundabsicherung eines frisch installierten **Ubuntu Server 26.04.1 LTS** (getestet in einer VirtualBox-Homelab-Umgebung).

## Umgesetzte Sicherheitsmaßnahmen
- **Paket-Management & Auto-Updates:** Aktualisierung aller Systempakete (`apt update && upgrade`) sowie Aktivierung von `unattended-upgrades` für automatische Sicherheitsupdates
- **Netzwerkfilter (`UFW`):** Restriktive Firewall-Policy mit expliziter Freigabe ausschließlich für SSH (`22/tcp`)
- **SSH-Absicherung:** Prüfung auf hinterlegten Public Key (`authorized_keys`), Validierung der Konfiguration (`sshd -t`) und Deaktivierung von Passwort-Logins (`PasswordAuthentication no`)
- **Intrusion Prevention (`Fail2Ban`):** Automatische IP-Sperre nach 5 fehlgeschlagenen SSH-Anmeldeversuchen innerhalb von 10 Minuten

## Verwendung
```bash
git clone https://github.com/yilmaz-akalin/ubuntu-server-hardening.git
cd ubuntu-server-hardening
chmod +x harden.sh
./harden.sh
```
