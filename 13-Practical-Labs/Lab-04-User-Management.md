# Lab 04 — User and Group Management

## Objective
Inspect users and groups, and understand account administration.

## Tasks
```bash
whoami
id
groups
getent passwd
getent group
```

On a disposable VM, with administrator authorization:
```bash
sudo groupadd labgroup
sudo adduser labuser
sudo usermod -aG labgroup labuser
id labuser
```

Clean up only after confirming the test account contains no needed data. Follow your distribution's user-management documentation.

## Questions
1. What are UID and GID?
2. What are supplementary groups?
3. Why is `-aG` used with `usermod`?
