# 08 — Package Management

Package managers install, update, configure, and remove software while tracking dependencies.

## APT on Debian, Ubuntu, and Kali
```bash
sudo apt update
apt search package-name
apt show package-name
sudo apt install package-name
sudo apt remove package-name
sudo apt purge package-name
sudo apt autoremove
sudo apt upgrade
```

## Important differences
- `apt update` refreshes package indexes; it does not upgrade installed packages.
- `apt upgrade` upgrades installed packages where possible.
- `apt remove` removes a package but may leave its configuration files.
- `apt purge` also removes package configuration files managed by the package manager.

Review proposed changes before confirming. Avoid mixing repositories from unrelated distributions.


## Kali Linux repositories and rolling updates
Kali is a rolling distribution: packages are updated continuously through the official Kali repositories. Use Kali's repository configuration and documentation; do not add Ubuntu repositories or random Debian repositories to a Kali system.

Inspect the configured sources:
```bash
cat /etc/apt/sources.list
ls -la /etc/apt/sources.list.d/
apt policy
```

A typical maintenance workflow is:
```bash
sudo apt update
apt list --upgradable
sudo apt upgrade
```

Kali documentation may recommend `full-upgrade` for a complete rolling-distribution upgrade. Review the proposed package changes carefully before confirming:
```bash
sudo apt full-upgrade
```

### Kali metapackages
Kali provides metapackages that install curated collections of tools. Examples include:
- `kali-linux-default`: the default tool selection for the standard installer.
- `kali-tools-top10`: a selection of commonly used security tools.
- Other `kali-tools-*` metapackages: tool groups organized by purpose.

Search before installing:
```bash
apt show kali-linux-default
apt show kali-tools-top10
apt search kali-tools-
```

Metapackages can install many packages and use substantial disk space. Read the package details and check available storage before installing. Do not install every Kali tool just to begin learning Linux.

Official reference: [Kali Branches and Repositories](https://www.kali.org/docs/general-use/kali-branches/).
