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


## Kali Linux notes
On current Kali installations, the normal workflow is to sign in with a regular user and use `sudo` for administrative tasks. Do not assume the account name is always `kali`; it depends on how the system was installed and configured.

Check your account:
```bash
whoami
id
groups
sudo -v
```

On Debian-based Kali systems, the `sudo` group is commonly used to grant administrative access. Group membership changes may require logging out and back in before they affect a new session.

**Practice safely:** create test users only in a virtual machine or another system you administer. Never change the privileges of your everyday account without understanding the consequences.
