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

## Kali Linux as a security-learning platform

Kali is a Debian-based distribution maintained for penetration testing, security research, digital forensics, and related professional workflows. It includes or provides access to many security tools, but having a tool installed does not mean every use is safe or authorized.

### Learn the workflow before the tools
1. Understand Linux commands, permissions, processes, and networking.
2. Learn a tool's purpose and limitations from its manual and official documentation.
3. Set up a lab you own, such as local virtual machines on an isolated virtual network.
4. Define the target and scope before testing.
5. Record commands, findings, and cleanup steps.

### Identify installed tools
```bash
command -v nmap
command -v wireshark
command -v msfconsole
apt search package-name
```

A command may be absent because its package or metapackage was not installed. Install only what you need from trusted Kali repositories.

### Keep the system secure
- Use a regular account and `sudo` only for administration.
- Keep Kali updated through official repositories.
- Enable only services you need.
- Protect SSH keys and credentials.
- Avoid exposing vulnerable lab services to public networks.
- Do not test public IPs, Wi-Fi networks, websites, or other people's devices without explicit authorization.

Official guide: [Kali Linux Documentation](https://www.kali.org/docs/).
