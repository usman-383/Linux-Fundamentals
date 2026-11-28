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
