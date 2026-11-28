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


## Kali Linux service and process checks
Kali uses systemd on standard installations. You can inspect system services and logs with:

```bash
systemctl --type=service --state=running
systemctl status NetworkManager
systemctl status ssh
journalctl -b -p warning
```

A service may be installed but disabled or stopped. For example, the SSH server is not necessarily enabled by default. Check its status before attempting to connect:

```bash
sudo systemctl status ssh
```

Only enable or expose services when you need them. Starting an SSH server can make the machine reachable over the network, so use strong authentication and restrict access appropriately.
