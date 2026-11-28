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
