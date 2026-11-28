# Kali Linux — Getting Started Guide

This guide introduces Kali Linux as the main distribution used in this learning repository. It is designed for a beginner who wants to understand the operating system, manage it safely, and gradually learn its security-focused toolset.

## 1. What is Kali Linux?
Kali Linux is a Debian-based Linux distribution maintained by OffSec. It is designed for penetration testing, security auditing, digital forensics, and security research. It includes a curated collection of tools and provides additional tools through its official repositories.

Kali is also a full Linux operating system, so you can use it to learn the terminal, filesystem, permissions, users, processes, package management, networking, and Bash scripting.

Kali is specialized; you do not need its security tools to learn ordinary Linux fundamentals.

## 2. Understand your installation
Kali can run directly on hardware (bare metal), in a virtual machine, from a live USB, or alongside another operating system (dual boot).

Check your environment:
```bash
cat /etc/os-release
uname -r
hostnamectl
whoami
id
```

Record whether you use bare metal or a VM. Hardware access, wireless adapters, storage, and snapshots behave differently in each environment.

## 3. First-day terminal orientation
```bash
pwd
ls -lah
whoami
id
hostname
date
uname -a
cat /etc/os-release
ip addr
df -h
free -h
```

Read the output rather than only memorizing commands. Use `man command` or `command --help` for documentation.

## 4. User account and sudo
Use a normal user account for everyday work. Run administrative commands with `sudo` only when required.

```bash
whoami
groups
sudo -l
sudo -v
```

Do not assume every Kali installation has the same username. Do not enable root login or run the desktop as root as a shortcut.

## 5. APT package management
Kali uses APT and Debian packages.

```bash
sudo apt update
apt search package-name
apt show package-name
sudo apt install package-name
sudo apt remove package-name
sudo apt autoremove
```

Before installing a package, check its description and disk requirements. Read the list of proposed changes before confirming upgrades or removals.

### Rolling release updates
Kali is a rolling distribution. Use official Kali repositories and follow the official upgrade guidance. A common upgrade command is:

```bash
sudo apt full-upgrade
```

Back up important files and review proposed changes before confirming. Avoid major upgrades immediately before an important deadline.

## 6. Kali repositories
Repository definitions are commonly stored in:

```bash
cat /etc/apt/sources.list
ls -la /etc/apt/sources.list.d/
apt policy
```

Do not add Ubuntu repositories or random third-party repositories to Kali. Mixing repositories can cause dependency conflicts and break the installation. Follow Kali's official repository documentation.

## 7. Kali metapackages and tools
A metapackage is a package that depends on a collection of other packages. Kali provides metapackages for groups of tools.

Examples:
- `kali-linux-default`: default tool collection associated with the standard installer.
- `kali-tools-top10`: selected commonly used security tools.
- Other `kali-tools-*` packages: collections grouped by purpose.

Inspect before installing:

```bash
apt show kali-linux-default
apt show kali-tools-top10
apt search kali-tools-
```

These collections can be large. You do not need to install all of them. Learn what each tool does and install only what you need.

## 8. Desktop and system configuration
Available desktop options depend on your installation.

```bash
kali-tweaks
kali-undercover
systemctl status NetworkManager
```

- `kali-tweaks` offers supported Kali configuration options.
- `kali-undercover` changes the desktop appearance to a Windows-like theme; it does not change the operating system.
- NetworkManager commonly manages network connections on Kali desktop installations.

## 9. Networking basics
Start by inspecting your own system:

```bash
ip link
ip addr
ip route
nmcli device status
nmcli connection show
rfkill list
ss -tuln
getent hosts kali.org
```

Wireless interface names vary. Monitor mode, packet injection, and external adapter support depend on hardware and drivers. Do not assume every laptop's built-in Wi-Fi supports these features.

## 10. Where Kali tools and documentation live
Useful locations include:
- `/usr/share/doc/`: package documentation.
- `/usr/share/man/`: manual pages.
- `/usr/share/wordlists/`: wordlists from packages that provide them.
- `/etc/apt/`: APT configuration.
- `/var/log/`: system and service logs.

A tool may not be installed by default. Check it:

```bash
command -v nmap
apt show nmap
dpkg -l | grep nmap
```

Use `man nmap` and official tool documentation to learn usage and limitations.

## 11. Safe security practice
Only test systems, applications, wireless networks, and accounts that you own or have explicit permission to assess.

A good beginner lab:
- Use your own Kali machine as the testing workstation.
- Create intentionally vulnerable target virtual machines.
- Put the VMs on an isolated host-only or internal virtual network.
- Take snapshots before experiments.
- Keep vulnerable targets off public networks.
- Record the scope, steps, observations, and cleanup.

Never scan random public IP addresses or test someone else's Wi-Fi or website without permission.

## 12. Suggested learning order
1. Linux terminal and filesystem.
2. File permissions and ownership.
3. Users, groups, and sudo.
4. Processes and systemd services.
5. APT and Kali repositories.
6. Bash scripting.
7. TCP/IP, DNS, routes, and SSH.
8. Storage and system logs.
9. Security fundamentals and lab ethics.
10. Introductory security tools in a controlled lab.

## 13. Packages, tools, and resources\nFor a categorized tool guide, package reference, and safe practice platforms, see [Kali Linux Tools and Package Guide](../Resources/Kali-Linux-Tools-and-Packages.md) and [Linux Package Reference](../Resources/Linux-Package-Reference.md). Check the official Kali tools catalog before installing a package.\n\n## 14. Official Kali resources
- [Kali Linux Documentation](https://www.kali.org/docs/)
- [Get Kali](https://www.kali.org/get-kali/)
- [Kali Installation Guide](https://www.kali.org/docs/installation/)
- [Kali Tools](https://www.kali.org/tools/)
- [Kali Metapackages](https://www.kali.org/docs/general-use/metapackages/)
- [Kali Network Repositories](https://www.kali.org/docs/general-use/kali-linux-sources-list-repositories/)

## 15. Getting-started checklist
- [ ] Identify my Kali version and kernel.
- [ ] Understand my user account and sudo permissions.
- [ ] Learn navigation and file commands.
- [ ] Inspect filesystem directories.
- [ ] Understand permissions and ownership.
- [ ] Learn APT and inspect repository configuration.
- [ ] Inspect network interfaces and routes.
- [ ] Learn how to find package documentation.
- [ ] Set up an isolated practice lab.
- [ ] Keep notes of commands and results.

**Learning principle:** Understand Linux first, then learn Kali's specialized tools. A strong Linux foundation makes security tools easier to understand and use responsibly.
