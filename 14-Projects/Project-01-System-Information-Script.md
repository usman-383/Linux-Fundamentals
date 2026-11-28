# Project 01 — System Information Script

## Goal
Create a Bash script that prints a readable summary of the current machine.

## Starter implementation
```bash
#!/usr/bin/env bash
set -euo pipefail

echo "=== System Information ==="
printf 'Hostname: %s\n' "$(hostname)"
. /etc/os-release
printf 'Distribution: %s\n' "${PRETTY_NAME:-Unknown}"
printf 'Kernel: %s\n' "$(uname -r)"
printf 'Uptime: %s\n' "$(uptime -p)"
echo
free -h
df -h /
```

Save as `system-info.sh`, run `chmod +x system-info.sh`, then execute `./system-info.sh`.

## Extensions
Add a timestamp, save output to a report file, and handle missing optional commands gracefully.
