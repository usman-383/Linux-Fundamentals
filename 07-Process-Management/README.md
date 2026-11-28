# 07 — Process Management

A process is a running instance of a program. Each process has a process ID (PID).

## Inspect processes
```bash
ps
ps aux
top
pgrep -a process-name
pstree
```

## Signals
```bash
kill PID
kill -TERM PID
kill -KILL PID
pkill process-name
```

Prefer a graceful TERM signal before KILL. SIGKILL cannot be caught or handled and should be a last resort. Confirm the PID before terminating a process.

## Jobs and priorities
```bash
jobs
bg
fg
nice -n 10 command
renice 10 -p PID
```

## Services on systemd systems
```bash
systemctl status service-name
systemctl list-units --type=service
sudo systemctl start service-name
sudo systemctl stop service-name
journalctl -u service-name
```
