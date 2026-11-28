# 01 — Introduction to Linux

## What is Linux?
Linux is an open-source, Unix-like operating-system kernel first released by Linus Torvalds in 1991. The kernel manages hardware, memory, processes, devices, filesystems, and system calls. A Linux distribution combines the kernel with utilities, libraries, package management, and applications.

## Important terms
- **Kernel:** core component managing system resources and hardware.
- **Shell:** command interpreter, such as Bash.
- **Terminal emulator:** application providing access to a shell.
- **Distribution:** complete operating-system package built around Linux.
- **Open source:** source code can be inspected and, under its license, modified and redistributed.

## Common distributions
| Distribution | Typical use |
|---|---|
| Ubuntu | Desktop, server, cloud |
| Debian | Stable general-purpose systems |
| Kali Linux | Security testing and auditing |
| Fedora | Modern general-purpose Linux |
| Arch Linux | Flexible rolling-release system |

Kali is specialized for security work; it is not required for learning everyday Linux administration.

## Simplified architecture
Hardware → Linux kernel → system libraries and services → shell or desktop → applications.

## Check your system
```bash
uname -a
cat /etc/os-release
hostnamectl
```

## Self-check
1. Difference between kernel and distribution?
2. Is Bash the Linux kernel?
3. Name two Linux distributions.
4. What does open source mean?
