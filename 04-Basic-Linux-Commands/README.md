# 04 — Basic Linux Commands

## Navigation
```bash
pwd
ls
ls -l
ls -a
ls -lah
cd /path/to/directory
cd ~
cd ..
```

## Files and directories
```bash
touch notes.txt
mkdir practice
mkdir -p practice/week1
cp notes.txt notes-copy.txt
mv notes-copy.txt practice/
rm notes.txt
rmdir empty-directory
```

## Reading and processing text
```bash
cat file.txt
less file.txt
head -n 10 file.txt
tail -n 10 file.txt
wc -l file.txt
grep -n "error" app.log
sort names.txt
cut -d: -f1 /etc/passwd
```

## Searching
```bash
find ~ -type f -name "*.txt"
grep -Rni "TODO" ~/projects
```

## System information
```bash
whoami
id
uname -a
cat /etc/os-release
uptime
free -h
df -h
lsblk
```

## Help
```bash
man ls
ls --help
type cd
help cd
```

**Caution:** `rm` normally deletes files without sending them to a recycle bin. Verify paths before deleting anything.


## Kali Linux commands and tool discovery
Kali includes many security tools, but the tools available depend on which image and metapackages were installed. First identify a command and the package that provides it:

```bash
command -v nmap
which nmap
apt search nmap
apt show nmap
dpkg -l | grep nmap
dpkg -L nmap
```

Useful Kali-specific commands:
```bash
kali-tweaks
kali-undercover
```

- `kali-tweaks` provides supported configuration choices for parts of a Kali installation. Available options vary by release.
- `kali-undercover` switches the desktop appearance to a Windows-like theme; it does not make the system Windows.

Do not assume a tool is installed just because it is associated with Kali. Check first, then install it from the official Kali repositories if needed.
