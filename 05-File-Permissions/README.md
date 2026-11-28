# 05 — File Permissions

Linux permissions control who can read, write, or execute a file or access a directory.

## Permission classes
- **User (u):** file owner.
- **Group (g):** members of the file's group.
- **Others (o):** everyone else.
- **All (a):** user, group, and others.

## Permission meanings
- **Read (r):** read file contents; for directories, list names.
- **Write (w):** change file contents; for directories, create/delete/rename entries, subject to other controls.
- **Execute (x):** run a file; for directories, traverse/search it.

## Numeric values
Read = 4, write = 2, execute = 1.
- 7 = rwx
- 6 = rw-
- 5 = r-x
- 4 = r--

Examples: `644` means owner can read/write and group/others can read. `755` means owner has all permissions and group/others can read and execute.

## Commands
```bash
ls -l file
chmod 644 notes.txt
chmod 755 script.sh
chmod u+x script.sh
chown user:group file
chgrp group file
umask
stat file
```

For directories, execute permission is needed to traverse them. Avoid using `chmod -R 777` as a general fix.


## Kali Linux administration notes
Kali is commonly used with a regular, non-root user account and `sudo` for individual administrative commands. Check your current identity and privileges:

```bash
whoami
id
sudo -l
```

Use `sudo` only when a task requires administrative privileges. Do not run your browser, editor, or security tools as root without a specific reason.

## Special permission bits
Linux also supports special permission bits:
- **SUID (4):** an executable runs with the file owner's effective user ID, subject to system and filesystem behavior.
- **SGID (2):** on executables it affects effective group identity; on directories, new entries commonly inherit the directory's group.
- **Sticky bit (1):** on shared directories, users generally can remove only their own entries (or entries they own/manage as privileged users).

Inspect these safely:
```bash
ls -ld /tmp
stat /tmp
find /usr/bin -perm -4000 -type f 2>/dev/null
```

The SUID search is for learning and auditing only. Do not change special permissions on system executables.
