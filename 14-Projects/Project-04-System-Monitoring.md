# Project 04 — System Monitoring Report

## Goal
Create a script that reports basic system health information.

## Suggested metrics
- CPU load averages (`uptime`)
- Memory usage (`free -h`)
- Disk usage (`df -h`)
- Top processes (`ps` or `top`)
- Uptime and timestamp

## Starter commands
```bash
date
uptime
free -h
df -h
ps -eo pid,comm,%cpu,%mem --sort=-%cpu | head
```

## Extensions
Save a report periodically using cron or a systemd timer. Add thresholds and clear warnings, but do not claim that one metric alone proves a system is healthy or compromised.
