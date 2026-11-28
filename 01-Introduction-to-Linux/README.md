# 01 — Introduction to Linux

## What is Linux?
Linux is an open-source, Unix-like operating-system kernel first released by Linus Torvalds in 1991. The kernel manages hardware, memory, processes, devices, filesystems, and system calls. A Linux distribution combines the kernel with utilities, libraries, package management, and applications.

## My Linux environment
**My primary Linux distribution is Kali Linux.** I use Kali Linux for hands-on learning, practicing terminal commands, completing Linux labs, and exploring system administration and security fundamentals. This repository's practical examples are primarily based on Kali Linux.

Kali Linux is based on Debian and includes tools for security testing and digital forensics. It can also be used to learn general Linux commands and administration. However, Kali is a specialized distribution; it is not necessary for everyday Linux learning.

## Important terms
- **Kernel:** core component managing system resources and hardware.
- **Shell:** command interpreter, such as Bash.
- **Terminal emulator:** application providing access to a shell.
- **Distribution:** complete operating-system package built around Linux.
- **Open source:** source code can be inspected and, under its license, modified and redistributed.

## Common distributions
| Distribution | Typical use |
|---|---|
| Kali Linux | Security testing, digital forensics, and Linux practice |
| Ubuntu | Desktop, server, and cloud |
| Debian | Stable general-purpose systems |
| Fedora | Modern general-purpose Linux |
| Arch Linux | Flexible rolling-release system |

## Simplified architecture
Hardware → Linux kernel → system libraries and services → shell or desktop → applications.

## Check your Kali Linux system
Run these commands in your terminal to view your distribution and system information:

```bash
uname -a
cat /etc/os-release
hostnamectl
```

## Self-check
1. What is the difference between a kernel and a distribution?
2. Is Bash the Linux kernel?
3. Which Linux distribution am I using for this learning journey?
4. What does open source mean?
