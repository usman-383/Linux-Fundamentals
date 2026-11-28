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

## Networking on Kali Linux

Kali commonly uses NetworkManager on desktop installations. Inspect connections with:

```bash
nmcli general status
nmcli device status
nmcli connection show
rfkill list
ip link
ip addr
ip route
```

- `nmcli` displays and manages NetworkManager connections.
- `rfkill` reports radio-device block status, such as Wi-Fi or Bluetooth.
- `ip` displays interfaces, addresses, and routes.

Wireless interface names vary (for example, `wlan0` or `wlp2s0`). Check the actual name with `ip link`. Monitor mode and packet injection depend on adapter hardware, drivers, and regulatory constraints; they are not guaranteed by installing Kali.

Tools such as Nmap and Wireshark may be installed separately or through selected tool collections. Check availability first:

```bash
command -v nmap
command -v wireshark
apt show nmap
```

Use scanning and capture tools only on networks and devices you own or have explicit permission to test. A safe first lab is to inspect your own IP address, default route, DNS resolution, and listening sockets.
