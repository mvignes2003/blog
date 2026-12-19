---
layout: post
title: "Network Interfaces and IP Configuration"
date: 2026-12-19 12:00:00 +0000
categories: [DevOps, Linux Administration]
tags: [linux, networking, ip]
mermaid: true
---

A Linux server needs a network connection to communicate with other computers, access the internet, and provide services to users.

For example:

- A web server communicates with users through a network.
- An application server communicates with a database server.
- An administrator connects to a remote Linux server using SSH.

To understand how Linux communicates over a network, we first need to learn about network interfaces and IP addresses.

In this article, we will learn how to identify network interfaces, check IP addresses, view network routes, and test network connectivity.

## 1. What is Computer Networking?

Computer networking means connecting two or more devices so they can communicate and share information.

For example, imagine two computers connected to the same network.

```mermaid
flowchart TD
    A["Computer A"] <-->|"Network Communication"| B["Computer B"]
    A --- C["IP: 192.168.1.10"]
    B --- D["IP: 192.168.1.20"]
```

Each device uses network addressing to identify and communicate with other devices.

A network can be used to:

- Share files and information.
- Access websites.
- Connect to remote servers.
- Communicate with databases.
- Access applications hosted on other systems.

Networking is an important foundation for Linux server administration and DevOps.

## 2. Understanding Network Interfaces

A **network interface** is a connection point that allows a computer to communicate with a network.

It can be a physical network adapter or a virtual interface created by software.

For example:

- Ethernet interface – Wired network connection.
- Wireless interface – Wi-Fi connection.
- Loopback interface – Internal communication within the same computer.
- Virtual interface – Interface created by software or virtualization.

Linux assigns names to network interfaces.

Common examples include:

| Interface Name | Purpose |
|---|---|
| `eth0` | Traditional Ethernet interface |
| `ens33` | Ethernet interface with predictable naming |
| `enp0s3` | Ethernet interface |
| `wlan0` | Traditional wireless interface |
| `wlp2s0` | Wireless interface |
| `lo` | Loopback interface |

Actual interface names depend on the hardware and system configuration.

## 3. Understanding the Loopback Interface

The loopback interface is a special network interface used for communication within the same computer.

Its interface name is:

```text
lo
```

Its commonly used IPv4 address is:

```text
127.0.0.1
```

This address is also called `localhost`.

For example, you can test the loopback connection using:

```bash
ping -c 4 127.0.0.1
```

This sends four network requests to the local computer.

The loopback interface is useful for testing network-related services without communicating with another device.

## 4. Understanding IP Addresses

An **IP Address** stands for Internet Protocol Address.

It is a logical address assigned to a network interface so that devices can identify and communicate with each other over an IP network.

For example:

```text
192.168.1.100
```

This is an example of an IPv4 address.

A Linux server may have an IP address assigned by a router or configured manually.

### Private and Public IP Addresses

IP addresses are commonly classified as private or public.

**Private IP Address**

Used inside private networks such as home, office, and internal server networks.

Common private IPv4 ranges:

| Range | Address Range |
|---|---|
| Class A private range | `10.0.0.0` to `10.255.255.255` |
| Class B private range | `172.16.0.0` to `172.31.255.255` |
| Class C private range | `192.168.0.0` to `192.168.255.255` |

**Public IP Address**

Used for communication over the public internet.

For example, a cloud server may have a public IP address that allows users to access its hosted application.

## 5. Understanding IPv4 and IPv6

There are two main versions of the Internet Protocol.

### IPv4

IPv4 uses a 32-bit address.

Example:

```text
192.168.1.100
```

It is written as four numbers separated by dots.

Each number ranges from 0 to 255.

### IPv6

IPv6 uses a 128-bit address.

Example:

```text
2001:db8:abcd:0012::1
```

It uses hexadecimal values separated by colons.

IPv6 was introduced to provide a much larger address space than IPv4.

### IPv4 vs IPv6

| Feature | IPv4 | IPv6 |
|---|---|---|
| Address Size | 32-bit | 128-bit |
| Format | Decimal | Hexadecimal |
| Separator | Dot (`.`) | Colon (`:`) |
| Example | `192.168.1.10` | `2001:db8::1` |

Both IPv4 and IPv6 are used in modern networks.

## 6. Checking Network Interfaces

Linux provides the `ip` command to manage and inspect network interfaces.

To view all network interfaces:

```bash
ip link
```

This displays information such as:

- Interface name.
- Interface state.
- MAC address.
- Network interface flags.

To display interfaces in a shorter format:

```bash
ip -br link
```

Example output:

```text
lo       UNKNOWN
ens33    UP
```

### Understanding Interface States

- `UP` – The interface is administratively enabled.
- `DOWN` – The interface is administratively disabled.
- `UNKNOWN` – The operational state cannot be determined clearly.

The exact state depends on the interface type and system configuration.

To view detailed information about a specific interface:

```bash
ip link show ens33
```

Replace `ens33` with your actual interface name.

## 7. Checking IP Addresses

To view IP addresses assigned to all network interfaces:

```bash
ip addr
```

You can also use:

```bash
ip a
```

Both commands display network interface and IP address information.

For a shorter output:

```bash
ip -br addr
```

Example output:

```text
lo       UNKNOWN   127.0.0.1/8 ::1/128
ens33    UP        192.168.1.100/24
```

### Understanding the Output

- `lo` – Loopback interface.
- `ens33` – Network interface.
- `127.0.0.1` – Loopback IPv4 address.
- `192.168.1.100` – Example IPv4 address assigned to the network interface.
- `/24` – Network prefix length.

The `/24` prefix indicates that the first 24 bits identify the network portion of the IPv4 address.

To check the IP address of a particular interface:

```bash
ip addr show ens33
```

This is useful when identifying the IP address of a Linux server.

## 8. Understanding MAC Addresses

A **MAC Address** stands for Media Access Control Address.

It is an address associated with a network interface and is mainly used for communication within a local network.

Example:

```text
00:1A:2B:3C:4D:5E
```

To view MAC addresses:

```bash
ip link
```

Look for the `link/ether` field.

Example:

```text
link/ether 00:1a:2b:3c:4d:5e
```

The MAC address helps identify a network interface at the data link layer.

## 9. Understanding Network Routes

An IP address identifies a network interface, but the system also needs to know where to send network traffic.

A **routing table** contains information about where network packets should go.

For example, when a Linux server accesses the internet, it usually sends traffic through a default gateway.

A default gateway is commonly a router that forwards traffic to other networks.

To view the routing table:

```bash
ip route
```

Example output:

```text
default via 192.168.1.1 dev ens33
192.168.1.0/24 dev ens33 proto kernel scope link
```

### Understanding the Output

- `default` – Default route used when no more specific route matches.
- `via 192.168.1.1` – Gateway address.
- `dev ens33` – Network interface used.
- `192.168.1.0/24` – Local network route.

To view only the default route:

```bash
ip route show default
```

This helps identify the gateway used by the Linux server.

## 10. Checking Network Connectivity

After configuring a network interface, we need to check whether the system can communicate with other devices.

Linux provides the `ping` command for this purpose.

### Test Local Connectivity

```bash
ping -c 4 127.0.0.1
```

This tests the local loopback interface.

### Test Gateway Connectivity

First, identify your gateway:

```bash
ip route
```

Then ping the gateway address.

For example:

```bash
ping -c 4 192.168.1.1
```

Replace the address with your actual gateway.

### Test External Connectivity

You can test connectivity to an external IP address:

```bash
ping -c 4 8.8.8.8
```

`8.8.8.8` is a public DNS server operated by Google.

If the command receives replies, it indicates that the destination is reachable through the network.

However, some networks block ping requests. Therefore, no reply does not always mean the network is completely disconnected.

## 11. Understanding DNS Basics

DNS stands for **Domain Name System**.

It converts domain names into IP addresses so that computers can locate services using readable names.

For example:

```text
google.com
     |
     v
DNS Lookup
     |
     v
IP Address
```

Without DNS, users would need to remember IP addresses instead of domain names.

### Check DNS Resolution

Linux provides the `getent` command to look up host information.

Run:

```bash
getent hosts google.com
```

If DNS resolution works, it should display an IP address associated with the domain.

You can also check DNS configuration on systems using systemd-resolved:

```bash
resolvectl status
```

This displays DNS configuration and information about network interfaces.

### Test DNS and Network Connectivity

Try:

```bash
ping -c 4 google.com
```

This tests whether the hostname can be resolved and whether the destination responds to ping.

If pinging an IP address works but pinging a domain name fails, DNS resolution may be the problem.

## 12. Understanding Basic Network Communication

Let's understand how a Linux server communicates with another computer.

```mermaid
flowchart TD
    A["Linux Server"] --> B["Network Interface"]
    B --> C["IP Address"]
    C --> D["Router / Gateway"]
    D --> E["Other Network or Internet"]
    E --> F["Destination Server"]
```

Each component plays an important role:

- Network interface provides the connection.
- IP address identifies the device on the network.
- Gateway forwards traffic to other networks.
- Destination server receives the communication.

This is a simplified representation of network communication.

## 13. Why Networking Matters in DevOps

Networking is one of the most important foundations of DevOps.

DevOps engineers work with applications and servers that communicate with each other.

Networking knowledge helps them:

- Identify server IP addresses.
- Check network connectivity.
- Troubleshoot communication problems.
- Understand gateways and routing.
- Configure remote server access.
- Deploy applications that communicate over networks.

For example, if a web application cannot connect to a database server, checking network interfaces, IP addresses, and routes is an important starting point for troubleshooting.

## Key Takeaways

- Computer networking allows devices to communicate.
- Network interfaces provide network connectivity.
- `lo` is the loopback interface.
- IP addresses identify network interfaces.
- IPv4 uses 32-bit addresses, while IPv6 uses 128-bit addresses.
- `ip link` displays network interfaces.
- `ip addr` displays assigned IP addresses.
- `ip route` displays routing information.
- `ping` tests network reachability.
- DNS converts domain names into IP addresses.
- Networking knowledge is essential for Linux administration and DevOps.
