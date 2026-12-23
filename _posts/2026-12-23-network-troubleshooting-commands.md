---
layout: post
title: "Network Troubleshooting Commands: ping, traceroute, ip, ss & nslookup"
date: 2026-12-23 10:30:00 +0000
categories: [DevOps, Computer Networking]
tags: [networking, troubleshooting, ping, traceroute, ip, ss, nslookup]
mermaid: true
---

## 1. What is Network Troubleshooting?

**Network Troubleshooting** is the process of identifying, diagnosing, and fixing problems that prevent devices, servers, and applications from communicating over a network.

Network problems can occur for different reasons:

- Incorrect IP configuration.
- DNS resolution failure.
- Network connectivity problems.
- Incorrect routing.
- Firewall restrictions.
- Services not listening on the expected ports.

Network troubleshooting commands help administrators investigate these problems.

## 2. Why Is Network Troubleshooting Important?

Network troubleshooting is important because network problems can affect application availability and server communication.

For example:

- A website may not load because DNS resolution is failing.
- An application may not connect to a database because the database port is unreachable.
- An administrator may not be able to access a server through SSH.
- A server may have an incorrect default gateway.

Instead of changing configurations randomly, administrators use diagnostic commands to identify the actual problem.

### Basic Troubleshooting Flow

```mermaid
flowchart TD
    A["Network Problem"] --> B["Check IP Configuration"]
    B --> C["Test Connectivity"]
    C --> D["Check Network Path"]
    D --> E["Check DNS Resolution"]
    E --> F["Check Listening Ports"]
    F --> G["Identify and Fix the Problem"]
```

## 3. ping – Test Network Connectivity

The `ping` command checks whether another device or server responds to ICMP Echo Requests.

It is commonly used to investigate basic network connectivity.

### Basic Syntax

```bash
ping destination
```

### Example 1: Ping an IP Address

```bash
ping -c 4 8.8.8.8
```

Here:

- `ping` sends ICMP Echo Requests.
- `-c 4` sends four requests.
- `8.8.8.8` is the destination IP address.

Example output:

```text
PING 8.8.8.8 (8.8.8.8) 56(84) bytes of data.
64 bytes from 8.8.8.8: icmp_seq=1 ttl=117 time=12.4 ms
64 bytes from 8.8.8.8: icmp_seq=2 ttl=117 time=11.8 ms
64 bytes from 8.8.8.8: icmp_seq=3 ttl=117 time=12.1 ms
64 bytes from 8.8.8.8: icmp_seq=4 ttl=117 time=12.0 ms

--- 8.8.8.8 ping statistics ---
4 packets transmitted, 4 received, 0% packet loss
```

**Understanding the output:**

- `icmp_seq`: Sequence number of the request.
- `ttl`: Time To Live value in the received IP packet.
- `time`: Round-trip time for the response.
- `packet loss`: Percentage of requests without responses.

### Example 2: Ping a Domain Name

```bash
ping -c 4 google.com
```

This tests whether the domain can be resolved and whether the destination responds to ping requests.

### Example 3: Limit the Waiting Time

```bash
ping -c 4 -W 2 8.8.8.8
```

`-W 2` sets the timeout for each response to two seconds on Linux.

### When to Use ping

- Check basic connectivity.
- Check whether a destination responds.
- Observe packet loss.
- Measure round-trip time.
- Compare IP connectivity with domain-name connectivity.

**Important:** A failed ping does not always mean a server is down. Firewalls and network policies may block ICMP traffic.

## 4. traceroute – Trace the Network Path

The `traceroute` command helps identify the network path packets take toward a destination.

It displays intermediate routers, commonly called hops, between the source and destination.

This is useful when investigating routing problems or unexpected network delays.

### Install traceroute

On Ubuntu:

```bash
sudo apt update
sudo apt install traceroute
```

### Basic Syntax

```bash
traceroute destination
```

### Example

```bash
traceroute google.com
```

Example output:

```text
traceroute to google.com (142.250.183.14)

1  192.168.1.1       1.2 ms  1.1 ms  1.3 ms
2  10.20.0.1         5.4 ms  5.2 ms  5.5 ms
3  203.0.113.1      12.4 ms 12.1 ms 12.5 ms
4  * * *
5  142.250.183.14   18.2 ms 18.1 ms 18.3 ms
```

The addresses and timings above are illustrative.

**Understanding the output:**

- First column: Hop number.
- IP address: Router or device responding at that hop.
- Time values: Round-trip measurements for probes.
- `* * *`: No response received within the timeout for those probes.

### Limit the Number of Hops

```bash
traceroute -m 10 google.com
```

`-m 10` limits the maximum number of hops to 10.

### When to Use traceroute

- Investigate routing paths.
- Identify where delays may occur.
- Check whether traffic reaches its destination.
- Investigate possible routing interruptions.

**Note:** Some routers do not respond to traceroute probes. A missing hop does not automatically mean that traffic is blocked at that point.

## 5. ip – Inspect Network Interfaces and Routes

The `ip` command is used to inspect and manage network interfaces, IP addresses, routes, and other network settings in Linux.

It is useful when checking a server's network configuration.

### 5.1 Display Network Interfaces

```bash
ip link show
```

This displays available network interfaces and their link status.

### 5.2 Display IP Addresses

```bash
ip addr show
```

This displays IPv4 and IPv6 addresses assigned to network interfaces.

### 5.3 Display a Short Interface Summary

```bash
ip -br addr
```

Example output:

```text
lo       UNKNOWN   127.0.0.1/8 ::1/128
enp0s3   UP        192.168.1.100/24
```

This provides a compact view of interface names, states, and addresses.

### 5.4 Display the Routing Table

```bash
ip route show
```

Example output:

```text
default via 192.168.1.1 dev enp0s3
192.168.1.0/24 dev enp0s3 proto kernel scope link
```

This shows the default gateway and directly connected network.

### 5.5 Check the Route to a Destination

```bash
ip route get 8.8.8.8
```

This shows which route and network interface Linux would use to reach the destination.

### When to Use ip

- Check whether a network interface is up.
- Verify assigned IP addresses.
- Identify the default gateway.
- Inspect routing information.
- Investigate incorrect network configuration.

## 6. ss – Check Network Connections and Listening Ports

The `ss` command displays socket information in Linux.

A socket is an endpoint used by applications to communicate over a network.

Administrators use `ss` to check listening services and active network connections.

### 6.1 Display TCP Listening Ports

```bash
ss -tln
```

Options:

- `-t`: TCP sockets.
- `-l`: Listening sockets.
- `-n`: Display numerical addresses and ports.

Example output:

```text
State   Recv-Q  Send-Q  Local Address:Port
LISTEN  0       128     0.0.0.0:22
LISTEN  0       511     0.0.0.0:80
LISTEN  0       511     0.0.0.0:443
```

This indicates that services are listening on ports 22, 80, and 443 on all IPv4 interfaces.

### 6.2 Display UDP Listening Ports

```bash
ss -uln
```

This displays listening UDP sockets.

### 6.3 Display TCP Connections

```bash
ss -tn
```

This displays TCP sockets and their connection states.

### 6.4 Display Process Information

```bash
sudo ss -tlnp
```

The `-p` option displays process information when available and permitted.

### 6.5 Check a Specific Port

```bash
ss -tln 'sport = :80'
```

This filters TCP listening sockets for local port 80.

### When to Use ss

- Check whether a service is listening.
- Identify which ports are in use.
- Inspect active TCP connections.
- Investigate application connectivity issues.
- Identify processes associated with listening sockets.

**Important:** A service listening on a port does not guarantee that remote devices can access it. Firewall rules, routing, and network interfaces also affect connectivity.

## 7. nslookup – Check DNS Resolution

The `nslookup` command is used to query DNS servers and retrieve information about domain names.

It helps identify whether a domain name resolves to an IP address.

### Basic Syntax

```bash
nslookup domain_name
```

### Example 1: Resolve a Domain

```bash
nslookup google.com
```

Example output:

```text
Server:         127.0.0.53
Address:        127.0.0.53#53

Non-authoritative answer:
Name:   google.com
Address: 142.250.183.14
```

The output is illustrative. Actual addresses and resolver details may differ.

**Understanding the output:**

- `Server`: DNS resolver used for the query.
- `Address`: Resolver address.
- `Name`: Requested hostname.
- `Address`: Resolved IP address.

`127.0.0.53` is commonly used by systemd-resolved as a local DNS stub resolver on Ubuntu. It is not necessarily the upstream DNS server.

### Example 2: Query a Specific DNS Server

```bash
nslookup google.com 8.8.8.8
```

This sends the DNS query to Google's public DNS resolver.

### Example 3: Find IPv6 Address

```bash
nslookup -type=AAAA google.com
```

This requests the domain's AAAA records.

### Example 4: Find Mail Server Records

```bash
nslookup -type=MX google.com
```

This requests the domain's mail exchange records.

### When to Use nslookup

- Check domain name resolution.
- Identify resolved IP addresses.
- Test a particular DNS resolver.
- Investigate DNS-related application problems.
- Query common DNS record types.

## 8. Practical Troubleshooting Examples

Let's understand how these commands help diagnose real-world network problems.

### Scenario 1: Server Cannot Reach the Internet

Suppose an Ubuntu server cannot access external websites.

Check its IP configuration:

```bash
ip -br addr
```

Check the routing table:

```bash
ip route show
```

Test connectivity to an external IP:

```bash
ping -c 4 8.8.8.8
```

If the IP responds, but domain names do not resolve, investigate DNS configuration.

```bash
nslookup google.com
```

This helps distinguish basic IP connectivity problems from DNS resolution problems.

### Scenario 2: Website Is Not Accessible

Suppose a website is not loading.

Check whether the domain resolves:

```bash
nslookup example.com
```

Check the network path:

```bash
traceroute example.com
```

Check whether the server has a listening HTTPS port:

```bash
sudo ss -tlnp
```

If the service is not listening on port 443, investigate the web server or application configuration.

If it is listening, continue checking firewall rules and remote connectivity.

### Scenario 3: SSH Connection Is Failing

Suppose an administrator cannot connect to a Linux server using SSH.

Check the server's IP address:

```bash
ip -br addr
```

Check whether SSH is listening:

```bash
sudo ss -tlnp 'sport = :22'
```

Test connectivity from the client:

```bash
ping -c 4 SERVER_IP
```

If ping succeeds but SSH still fails, check the SSH service, firewall rules, and whether TCP port 22 is reachable.

### Scenario 4: Network Communication Is Slow

Suppose users report that an application responds slowly.

Check basic connectivity:

```bash
ping -c 4 SERVER_IP
```

Inspect the network path:

```bash
traceroute SERVER_IP
```

Check active TCP connections on the server:

```bash
ss -tn
```

These commands provide useful clues about latency, routing, and connection activity.

They do not identify every possible performance issue. Application processing, database queries, and server resource usage may also need investigation.

## 9. Common Network Troubleshooting Errors

| Error or Symptom | Possible Reason | What to Check |
|---|---|---|
| `Destination Host Unreachable` | No usable route or local network reachability problem | IP and routing configuration |
| `Network is unreachable` | No suitable route available | Routing table |
| `Temporary failure in name resolution` | DNS resolution problem | DNS resolver and configuration |
| `Connection refused` | Destination actively rejected the TCP connection | Service and listening port |
| `Connection timed out` | No response within the timeout period | Firewall, routing, server availability |
| `Name or service not known` | Hostname resolution failed | Domain name and DNS |
| Ping packet loss | Network congestion, filtering, or connectivity issues | Network path and destination |

Remember that error messages provide clues, not always the exact cause.

A systematic troubleshooting process helps narrow down the problem.

## 10. Key Takeaways

- Network troubleshooting helps identify and resolve communication problems.
- `ping` tests basic connectivity using ICMP.
- `traceroute` displays the path toward a destination.
- `ip` displays network interfaces, IP addresses, and routes.
- `ss` helps inspect listening ports and network connections.
- `nslookup` checks DNS resolution.
- Different commands investigate different parts of network communication.
- A failed ping does not necessarily mean a server is unavailable.
- Always investigate the actual cause before changing network configuration.
