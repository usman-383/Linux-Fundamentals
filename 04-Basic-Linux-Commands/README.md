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
