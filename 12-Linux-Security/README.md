# 12 — Linux Security Fundamentals

## Core principles
- Least privilege: grant only the access needed.
- Keep software updated from trusted repositories.
- Use strong, unique passwords and multi-factor authentication where available.
- Protect SSH private keys and credentials.
- Review users, groups, permissions, services, and listening ports.
- Enable and maintain an appropriate firewall.
- Monitor logs and investigate unexpected activity.
- Keep tested backups.

## Useful inspection commands
```bash
who
last
id
sudo ss -tulpen
systemctl --type=service --state=running
journalctl -p warning -b
```

On systems where UFW is installed:
```bash
sudo ufw status verbose
```

Do not change firewall rules on a remote machine without ensuring you will not lock yourself out. Security testing must be authorized.
