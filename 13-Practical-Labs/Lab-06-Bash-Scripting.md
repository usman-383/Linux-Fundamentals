# Lab 06 — Bash Scripting

## Objective
Create and execute a simple interactive Bash script.

Create `greeting.sh`:
```bash
#!/usr/bin/env bash
set -euo pipefail

read -r -p "Enter your name: " name
printf 'Welcome to Linux, %s!\n' "$name"
```

Run:
```bash
chmod +x greeting.sh
./greeting.sh
```

## Extension
Modify the script to accept a name as a command-line argument. If no argument is supplied, ask the user to enter one.

## Questions
1. What is a shebang?
2. Why quote variables?
3. What does `set -euo pipefail` help with?
