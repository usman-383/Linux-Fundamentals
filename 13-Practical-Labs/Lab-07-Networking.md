# Lab 07 — Networking

## Objective
Inspect your own machine's network configuration.

## Tasks
```bash
ip addr
ip route
hostname
getent hosts example.com
ss -tuln
ping -c 4 1.1.1.1
```

A ping may fail because ICMP is filtered. Compare name resolution and route information rather than assuming the network is offline.

## Questions
1. What information does `ip addr` show?
2. What is the default route?
3. What is DNS used for?
4. What is the difference between TCP and UDP?
