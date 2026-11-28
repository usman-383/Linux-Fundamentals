# 10 — Linux Networking

## Inspect network configuration
```bash
ip addr
ip link
ip route
hostname
```

## Connectivity and name resolution
```bash
ping -c 4 1.1.1.1
getent hosts example.com
dig example.com
nslookup example.com
```

## Listening sockets
```bash
ss -tuln
ss -tulpn
```

## Transfer and remote access
```bash
curl -I https://example.com
wget https://example.com/file
ssh username@server-address
scp file.txt username@server-address:/path/
```

Core concepts: IP address, MAC address, subnet, default gateway, DNS, DHCP, ports, TCP, UDP, and SSH.

Only test systems and networks you own or are explicitly authorized to assess. Some networks block ICMP, so a failed ping does not always prove a host is down.
