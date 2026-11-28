# Kali Linux Tools and Package Guide

A learning-oriented index of useful Linux packages and Kali security tools. Tool availability depends on the Kali image, release, architecture, and selected metapackages. Do not install everything.

**Safety:** Use security tools only on systems, applications, accounts, and networks you own or have explicit permission to assess. Prefer isolated virtual-machine labs.

## 1. Check packages and commands

- cat /etc/os-release — identify the distribution.
- apt search PACKAGE — search package names and descriptions.
- apt show PACKAGE — inspect package details and dependencies.
- apt policy PACKAGE — check installed and candidate versions.
- dpkg -l — list installed packages.
- dpkg -L PACKAGE — list files installed by a package.
- dpkg -S /path/to/file — identify which package owns a file.
- command -v TOOL — check whether a command is available.

## 2. Useful everyday Linux packages

| Package | Purpose |
|---|---|
| man-db, manpages | Local manual pages |
| bash-completion | Shell completion |
| tree | Directory tree display |
| htop | Interactive process viewer |
| ncdu | Interactive disk usage |
| curl, wget | Transfer data and files |
| git | Version control |
| vim, nano | Terminal editors |
| tmux | Terminal multiplexer |
| jq | JSON processing |
| ripgrep | Fast text search (rg) |
| fd-find | Friendly file search (fdfind) |
| rsync | File synchronization |
| lsof | Inspect open files and sockets |
| build-essential | Compiler and build tools |
| python3, python3-venv, pipx | Python runtime, virtual environments, CLI apps |
| shellcheck, shfmt | Shell script linting and formatting |

Example starter installation (select only what you need):
    sudo apt update
    sudo apt install tree htop ncdu curl wget git tmux jq ripgrep fd-find rsync lsof shellcheck shfmt

Development packages:
    sudo apt install build-essential python3 python3-venv pipx

## 3. Networking and troubleshooting

| Tool / package | Purpose |
|---|---|
| iproute2 (ip, ss) | Interfaces, addresses, routes, sockets |
| iputils-ping | Basic reachability checks |
| traceroute | Network path diagnostics |
| dnsutils (dig, nslookup) | DNS queries |
| whois | Domain/IP registration lookup |
| tcpdump | Command-line packet capture |
| wireshark, tshark | Packet analysis |
| nmap | Host and service discovery |
| netcat-openbsd | Basic TCP/UDP testing |

Safe starter commands on your own system:
    ip addr
    ip route
    ss -tulpen
    dig example.com
    traceroute example.com
    sudo tcpdump -i any -c 20
    nmap 127.0.0.1

Do not scan third-party or public systems without explicit authorization.

## 4. Important Kali security tools by area

| Area | Tool / package | What it helps you learn |
|---|---|---|
| Information gathering | nmap | Host discovery and service enumeration in a lab |
| OSINT | theharvester | Public information gathering |
| DNS | dnsrecon, dnsenum | DNS records and configuration assessment |
| Web | whatweb | Identify web technologies |
| Web | gobuster, ffuf | Content discovery on authorized targets |
| Web | nikto | Basic web-server checks in a lab |
| Web | sqlmap | SQL injection testing on deliberately vulnerable apps |
| WordPress | wpscan | Assess WordPress installations with permission |
| Vulnerability research | searchsploit | Search Exploit-DB references |
| Security framework | metasploit-framework | Learn a modular testing framework in a lab |
| Packet analysis | wireshark, tshark | Interpret packet captures |
| Packet capture | tcpdump | Capture traffic for troubleshooting |
| Password auditing | john | Audit hashes you are authorized to assess |
| Password auditing | hashcat | Learn password-hash auditing with permitted test hashes |
| Wireless | aircrack-ng | Study Wi-Fi security using your own lab equipment |
| Wireless monitoring | kismet | Wireless discovery and monitoring where permitted |
| Forensics | autopsy, sleuthkit | Examine forensic disk images |
| File analysis | binwalk, exiftool | Inspect file metadata and embedded data |
| Reverse engineering | gdb, ghidra, radare2 | Debug and analyze binaries you may inspect |

### Recommended beginner tool order
1. curl, wget, dig, whois — basic Internet tools.
2. ip, ss, tcpdump, Wireshark — inspect your own network.
3. Nmap — service discovery on localhost or a lab VM.
4. WhatWeb and Gobuster/ffuf — web technologies and content discovery on a local vulnerable app.
5. SearchSploit — vulnerability research and responsible verification.
6. Autopsy/Sleuth Kit — forensics with sample disk images.
7. GDB/Ghidra — binary analysis using your own sample programs.

Understand the output and limitations; do not just collect tool names.

## 5. Kali metapackages

A metapackage installs a curated group of packages through dependencies. Collections can use substantial disk space.

| Metapackage | Purpose |
|---|---|
| kali-linux-core | Core Kali system |
| kali-linux-headless | Default headless tool set |
| kali-linux-default | Default tool set associated with standard desktop images |
| kali-tools-top10 | Selected popular security tools |
| kali-tools-information-gathering | Information gathering |
| kali-tools-vulnerability | Vulnerability assessment |
| kali-tools-web | Web assessment |
| kali-tools-wireless | Wireless tools |
| kali-tools-passwords | Password auditing |
| kali-tools-forensics | Digital forensics |
| kali-tools-reverse-engineering | Reverse engineering |
| kali-linux-labs | Learning and practice environments |
| kali-linux-everything | Very large collection; not recommended for beginners |

Inspect a metapackage before installing:
    apt show kali-tools-top10
    apt show kali-tools-information-gathering
    apt show kali-tools-web
    apt show kali-linux-everything

You can explore supported selections with kali-tweaks. Beginner recommendation: do not install kali-linux-everything. Install only tools needed for the topic you are studying.

## 6. Safe package workflow

1. Confirm your APT sources are official Kali repositories.
2. Run sudo apt update.
3. Inspect the package with apt show PACKAGE.
4. Review dependencies, download size, and proposed changes.
5. Install only what you need.
6. Read the manual and official documentation.
7. Remove unneeded packages only after checking dependencies.

Kali is rolling-release. Do not mix Ubuntu or unrelated Debian repositories into Kali; repository mixing can break dependencies and upgrades.

## 7. Learning resources

### Official Kali
- [Kali Linux Documentation](https://www.kali.org/docs/) — installation, configuration, troubleshooting.
- [Kali Tools directory](https://www.kali.org/tools/) — searchable tool and package catalog.
- [All Kali Tools](https://www.kali.org/tools/all-tools/) — complete tool listing.
- [Kali Metapackages](https://www.kali.org/docs/general-use/metapackages/) — tool collections.
- [Kali repository configuration](https://www.kali.org/docs/general-use/kali-linux-sources-list-repositories/) — supported APT sources.
- [Kali Training](https://kali.training/) — official training material.
- [Kali Blog](https://www.kali.org/blog/) — project updates and technical articles.

### Linux fundamentals
- [Linux Journey](https://linuxjourney.com/) — beginner lessons.
- [The Linux Command Line](https://linuxcommand.org/tlcl.php) — free command-line book.
- [GNU Bash Manual](https://www.gnu.org/software/bash/manual/) — Bash reference.
- [GNU Coreutils Manual](https://www.gnu.org/software/coreutils/manual/) — common utilities.
- [Linux man-pages](https://www.kernel.org/doc/man-pages/) — system call and library documentation.
- [Debian Administrator's Handbook](https://debian-handbook.info/) — Debian administration.

### Safe practice platforms
- [OverTheWire: Bandit](https://overthewire.org/wargames/bandit/) — Linux command-line challenges.
- [PortSwigger Web Security Academy](https://portswigger.net/web-security) — web security learning labs.
- [OWASP Juice Shop](https://owasp.org/www-project-juice-shop/) — deliberately vulnerable web application.
- [Metasploitable 2](https://docs.rapid7.com/metasploit/metasploitable-2/) — intentionally vulnerable VM.
- [TryHackMe](https://tryhackme.com/) — guided cybersecurity learning.

Keep vulnerable target machines isolated from public networks and follow each platform's scope and rules.

## 8. Document every tool you learn

For each tool, record its name, package name, purpose, installation command, version, safe example commands, output interpretation, limitations, authorization requirements, and official documentation link. This makes the repository a useful practical reference rather than a list of names.
