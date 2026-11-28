# Lab 09 — APT and Kali Package Management

## Objective
Learn how to inspect package information and understand Kali's APT workflow.

## Tasks
Refresh package indexes:

```bash
sudo apt update
```

Search for a package and inspect its information:

```bash
apt search nmap
apt show nmap
command -v nmap
```

If Nmap is not installed and you want to practice with it, inspect the package details first, then install it from the official Kali repositories:

```bash
sudo apt install nmap
nmap --version
```

Inspect repository configuration:

```bash
cat /etc/apt/sources.list
ls -la /etc/apt/sources.list.d/
```

## Questions
1. What is the difference between `apt update` and `apt upgrade`?
2. What does `apt show` display?
3. What is a Kali metapackage?
4. Why should you avoid mixing Ubuntu repositories with Kali?

Do not perform a full system upgrade just for this lab. Review proposed package changes before confirming any installation or removal.