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
