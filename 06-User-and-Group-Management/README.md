# 06 — User and Group Management

Linux uses user and group identities to control access to files and system resources.

## Inspect accounts
```bash
whoami
id
groups
getent passwd
getent group
```

## Common administration commands (Debian-based systems)
```bash
sudo adduser student2
sudo usermod -aG sudo student2
sudo passwd student2
sudo groupadd developers
sudo usermod -aG developers student2
id student2
```

## Important files
- `/etc/passwd`: account information, not ordinary password hashes.
- `/etc/shadow`: protected password hashes and aging information.
- `/etc/group`: group information.

On Debian-based systems, `adduser` is an interactive helper and `useradd` is a lower-level utility. The `-aG` combination appends supplementary groups; omitting `-a` with `-G` can replace existing supplementary groups.

Use a disposable VM for account-management exercises. Never commit credentials to Git.
