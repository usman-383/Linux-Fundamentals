# 09 — Shell and Bash Scripting

A shell reads commands and runs programs. Bash (Bourne Again SHell) is a widely used Linux shell.

## First script
Create `hello.sh`:
```bash
#!/usr/bin/env bash
set -u
echo "Hello from Bash"
read -r -p "What is your name? " name
printf 'Welcome, %s!\n' "$name"
```

Run:
```bash
chmod +x hello.sh
./hello.sh
```

## Learning sequence
1. Shebang and execution.
2. Variables and quoting.
3. User input and output.
4. Exit status and arguments.
5. Conditions and comparisons.
6. Loops.
7. Functions.
8. Redirection and pipes.
9. Error handling.
10. Scheduling with cron or systemd timers.

Read scripts before running them. Test on sample files and directories first.
