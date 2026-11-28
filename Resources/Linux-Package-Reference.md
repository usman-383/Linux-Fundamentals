# Linux Package Reference

Useful packages for learning Linux and administering Debian-based systems such as Kali Linux. Package names and availability can differ across distributions and releases.

## Core command-line and administration

| Package | Key commands / purpose |
|---|---|
| coreutils | ls, cp, mv, rm, chmod, chown and common utilities |
| findutils | find, xargs |
| grep | Search text |
| sed, gawk | Text processing |
| util-linux | lsblk, mount, fdisk and system utilities |
| procps | ps, top, free, pgrep |
| systemd | systemctl, journalctl |
| sudo | Permitted administrative commands |
| man-db, manpages | Local manual pages |
| less | Read files and command output |
| file | Identify file types |
| acl | Access control list utilities |
| attr | Extended file attributes |

## Networking and diagnostics

| Package | Key commands / purpose |
|---|---|
| iproute2 | ip, ss |
| iputils-ping | ping |
| dnsutils | dig, nslookup |
| traceroute | Route tracing |
| whois | Registration lookup |
| curl, wget | HTTP and file transfer |
| openssh-client | SSH client tools |
| openssh-server | SSH server; enable only when needed |
| tcpdump | Packet capture |
| wireshark | Packet analysis GUI |
| netcat-openbsd | TCP/UDP connection testing |

## Storage and filesystems

| Package | Purpose |
|---|---|
| parted | Partition management |
| gdisk | GPT partition management |
| dosfstools | FAT filesystem utilities |
| e2fsprogs | ext2/ext3/ext4 tools |
| btrfs-progs | Btrfs utilities |
| xfsprogs | XFS utilities |
| smartmontools | Disk health monitoring |
| ncdu | Interactive disk-usage inspection |
| rsync | File synchronization |

## Development and scripting

| Package | Purpose |
|---|---|
| git | Version control |
| build-essential | Compiler and build essentials |
| python3 | Python runtime |
| python3-venv | Isolated Python environments |
| pipx | Python CLI apps in isolated environments |
| shellcheck | Static analysis for shell scripts |
| shfmt | Format shell scripts |
| nodejs, npm | JavaScript runtime and package manager |
| default-jdk | Java development kit metapackage |

## Desktop and productivity

| Package | Purpose |
|---|---|
| network-manager | Network connection management |
| blueman | Bluetooth desktop manager |
| pavucontrol | Audio device and volume control |
| htop | Interactive process monitor |
| tmux | Terminal multiplexer |
| tree | Directory tree view |
| jq | JSON processing |

## Search and install

Search before installing:
    apt search package-name
    apt show package-name
    apt policy package-name

Install selected packages:
    sudo apt update
    sudo apt install package-name

Small general-purpose learning toolkit:
    sudo apt install man-db manpages tree htop ncdu curl wget git tmux jq shellcheck shfmt

Do not install every package in this reference. Choose according to the topic you are studying, review package details, and check available disk space.
