# Ubuntu Server Hardening & Baseline Setup

Automatisierte Grundabsicherung eines frisch installierten **Ubuntu Server 26.04.1 LTS** (getestet in einer VirtualBox-Homelab-Umgebung).

## Umgesetzte Sicherheitsmaßnahmen
- **Paket-Management:** Vollständige Aktualisierung aller Systempakete (`apt update && upgrade`)
- **Netzwerkfilter (`UFW`):** Restriktive Firewall-Policy mit expliziter Freigabe ausschließlich für SSH (`22/tcp`)
- **SSH-Absicherung:** Umstellung auf Ed25519-Public-Key-Authentifizierung und Deaktivierung von Passwort-Logins (`PasswordAuthentication no`)
- **Intrusion Prevention (`Fail2Ban`):** Automatische IP-Sperre nach 5 fehlgeschlagenen SSH-Anmeldeversuchen innerhalb von 10 Minuten

## Verwendung
```bash
git clone https://github.com/yilmaz-akalin/ubuntu-server-hardening.git
cd ubuntu-server-hardening
chmod +x harden.sh
./harden.sh
```
