# Linux Command Cheat Sheet

## Navigation
```bash
pwd
ls -lah
cd /path
cd ~
cd ..
```

## Files
```bash
touch file
cp source destination
mv old new
rm file
mkdir -p directory
cat file
less file
```

## Search and text
```bash
find . -name '*.txt'
grep -Rni 'pattern' .
wc -l file
head file
tail file
```

## Permissions
```bash
ls -l
chmod 644 file
chmod 755 script.sh
chown user:group file
```

## System and networking
```bash
uname -a
cat /etc/os-release
free -h
df -h
lsblk
ps aux
ip addr
ip route
ss -tuln
ssh user@host
```

## APT (Debian-based distributions)
```bash
sudo apt update
sudo apt upgrade
apt search package
sudo apt install package
sudo apt remove package
```

Use `man command` for full documentation. Verify paths and targets before modifying or deleting data.
