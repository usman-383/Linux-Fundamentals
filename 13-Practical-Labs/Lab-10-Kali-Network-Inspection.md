# Lab 10 — Network Inspection on Kali Linux

## Objective
Inspect your own Kali machine's network configuration without scanning other devices.

## Tasks
```bash
ip link
ip addr
ip route
nmcli general status
nmcli device status
nmcli connection show
rfkill list
ss -tuln
getent hosts kali.org
```

If NetworkManager or `nmcli` is unavailable in your environment, record that and use the `ip` commands instead.

## Questions
1. Which network interfaces are present?
2. Which interface has your active IP address?
3. What is the default gateway?
4. What does `ss -tuln` show?
5. What does `getent hosts kali.org` demonstrate?

This exercise is limited to inspecting your own machine. Do not run scans against public IP addresses, nearby Wi-Fi networks, or devices you do not own or have explicit permission to test.