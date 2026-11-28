# 03 — Linux File System

Linux organizes files in one directory tree beginning at the root directory `/`.

| Path | Purpose |
|---|---|
| `/` | Root of the filesystem tree |
| `/home` | Home directories for regular users |
| `/root` | Home directory of root |
| `/etc` | System-wide configuration |
| `/bin` | Essential commands; may link to `/usr/bin` |
| `/sbin` | System administration commands; layout varies |
| `/usr` | Applications, libraries, shared data |
| `/var` | Variable data such as logs and caches |
| `/tmp` | Temporary files |
| `/dev` | Device nodes |
| `/proc` | Virtual filesystem exposing process and kernel information |
| `/sys` | Kernel and device information |
| `/boot` | Bootloader and kernel-related files |
| `/mnt`, `/media` | Common mount locations |

## Paths
- Absolute path begins at `/`, e.g. `/home/student/notes.txt`.
- Relative path is interpreted from the current directory.
- `.` means current directory; `..` means parent; `~` means current user's home.

## Practice
```bash
pwd
ls -la /
cd /etc
pwd
cd ~
pwd
```

Do not modify or delete system files unless you understand the effect and have a recovery plan.


## Kali Linux notes: important locations
Kali follows the Debian filesystem hierarchy. These locations are especially useful when exploring the distribution:

| Location | Kali Linux context |
|---|---|
| `/usr/share/doc/` | Documentation installed by packages |
| `/usr/share/man/` | Manual pages |
| `/usr/share/applications/` | Desktop application launchers |
| `/usr/share/metasploit-framework/` | Metasploit Framework files, when installed |
| `/usr/share/wordlists/` | Wordlists supplied by some packages |
| `/var/log/` | System and service logs |
| `/etc/apt/` | APT configuration and repository definitions |
| `/etc/NetworkManager/` | NetworkManager configuration, when used |

Not every directory or tool exists on every installation. Kali installations can differ depending on the installer image and selected metapackages.

## Explore your Kali environment
```bash
cat /etc/os-release
ls -la /usr/share/
ls /usr/share/doc/ | head
ls /var/log/
findmnt
```

Use `dpkg -L package-name` to list files installed by a package. Avoid editing files under `/usr` directly; use package configuration and documentation instead.
