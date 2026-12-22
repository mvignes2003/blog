---
layout: post
title: "MAC Address, ARP & ICMP"
date: 2026-12-22 10:15:00 +0000
categories: [DevOps, Computer Networking]
tags: [networking, mac-address, arp, icmp]
mermaid: true
---

When devices communicate over a network, they need different types of addresses and communication mechanisms.

A **MAC Address** identifies a network interface on a local network.

**ARP** helps a device find the MAC address associated with a local IPv4 address.

**ICMP** helps devices exchange network control and diagnostic messages.

These three concepts play important roles in local network communication and troubleshooting.

In this article, we will understand how they work and how to inspect them using Linux commands.

## 1. What is a MAC Address?

A **MAC Address (Media Access Control Address)** is a hardware-level address used to identify a network interface on a local network.

It is commonly associated with Ethernet and Wi-Fi interfaces.

A MAC address is used for communication within a local network link.

**Example:**

```text
00:1A:2B:3C:4D:5E
```

A MAC address is normally represented using 48 bits (6 bytes).

Each pair of hexadecimal characters represents one byte.

### MAC Address Structure

A typical 48-bit MAC address contains two main parts:

1. **OUI (Organizationally Unique Identifier):** The first 24 bits, commonly assigned to an organization by the IEEE.
2. **Device Identifier:** The remaining 24 bits, used to identify an interface within the assigned address range.

```text
00:1A:2B : 3C:4D:5E
   OUI   : Device Identifier
```

**Important:**

- MAC addresses are usually written in hexadecimal format.
- A network interface can have a MAC address.
- MAC addresses are used for local link communication.
- MAC addresses can be changed or spoofed through software, so they are not reliable proof of a device's identity.

## 2. MAC Address vs IP Address

Both MAC addresses and IP addresses are used in network communication, but they serve different purposes.

| Feature | MAC Address | IP Address |
|---|---|---|
| Purpose | Local link identification | Logical network addressing |
| Common Size | 48 bits | IPv4: 32 bits, IPv6: 128 bits |
| Format | Hexadecimal | IPv4 dotted decimal / IPv6 hexadecimal |
| Used For | Local network delivery | Communication across networks |
| Example | `00:1A:2B:3C:4D:5E` | `192.168.1.10` |
| Scope | Local network link | Can identify devices across interconnected networks |

### Simple Example

Imagine your computer needs to communicate with another computer on the same local network.

- The IP address identifies the destination at the network layer.
- The MAC address helps deliver the frame to the destination interface on the local network.

When the destination is outside the local network, the frame is normally addressed to the MAC address of the next-hop router, not directly to the remote server's MAC address.

## 3. What is ARP?

**ARP (Address Resolution Protocol)** is used in IPv4 networks to find the MAC address associated with an IPv4 address on the local network.

When a device wants to send data to another device on the same local network, it needs the destination MAC address.

If that MAC address is not already available, ARP helps discover it.

### Why Do We Need ARP?

Imagine your computer has this network configuration:

```text
Computer IP:  192.168.1.10
Target IP:    192.168.1.20
```

Your computer knows the destination IP address, but it does not know the destination MAC address.

ARP helps find the MAC address associated with `192.168.1.20`.

## 4. How ARP Works – Request and Reply

ARP uses two important messages:

- ARP Request
- ARP Reply

Let's understand the process.

```mermaid
sequenceDiagram
    participant A as Computer A
    participant B as Computer B

    A->>A: Check ARP Cache
    Note over A: MAC address not found
    A->>B: ARP Request (Broadcast)
    Note over B: Checks requested IP
    B-->>A: ARP Reply (Unicast)
    Note over A: Stores IP-to-MAC mapping
    A->>B: Sends Ethernet Frame
```

### Step 1 – ARP Cache Check

Computer A checks its ARP cache to see whether it already knows the MAC address associated with the destination IP.

If an entry is available and valid, it can use that information.

### Step 2 – ARP Request

If the MAC address is unknown, Computer A sends an ARP Request as a broadcast message.

It asks:

"Who has 192.168.1.20?"

All devices on the local broadcast domain receive the request.

### Step 3 – ARP Reply

The device that owns `192.168.1.20` responds with an ARP Reply.

It provides its MAC address to Computer A.

### Step 4 – ARP Cache Update

Computer A stores the IP-to-MAC mapping in its ARP cache.

It can now send Ethernet frames to the destination using the discovered MAC address.

**Important:** ARP is used for IPv4. IPv6 uses Neighbor Discovery Protocol (NDP) instead of ARP.

## 5. What is an ARP Cache?

An **ARP Cache** stores recently discovered IPv4-to-MAC address mappings.

Instead of sending an ARP Request every time, a device can reuse an existing valid entry.

**Example:**

```text
IP Address       MAC Address
192.168.1.1      00:11:22:33:44:55
192.168.1.20     AA:BB:CC:DD:EE:FF
```

This allows the device to find the required local MAC address without repeating the discovery process every time.

ARP entries can expire or become invalid when network conditions change.

## 6. What is ICMP?

**ICMP (Internet Control Message Protocol)** is a network protocol used for sending control, error-reporting and diagnostic messages.

It helps devices and network systems report certain network conditions.

ICMP is commonly used by tools such as:

- `ping`
- `traceroute`

**Important:**

ICMP does not use TCP or UDP port numbers.

It works alongside IP to support network diagnostics and control messaging.

### Common ICMP Message Types

| ICMP Message | Purpose |
|---|---|
| Echo Request | Requests a response from another device |
| Echo Reply | Responds to an Echo Request |
| Destination Unreachable | Reports that a destination cannot be reached |
| Time Exceeded | Reports that a packet's lifetime has expired |

These messages help identify different network conditions.

## 7. How ICMP Works – Ping Example

The `ping` command uses ICMP Echo Request and Echo Reply messages to test whether a destination responds.

Let's understand the process.

```mermaid
sequenceDiagram
    participant A as Source Computer
    participant B as Destination

    A->>B: ICMP Echo Request
    B-->>A: ICMP Echo Reply
    Note over A: Calculates response time
```

### Step 1 – Echo Request

The source computer sends an ICMP Echo Request to the destination.

### Step 2 – Destination Receives Request

If the destination is reachable and configured to respond, it processes the request.

### Step 3 – Echo Reply

The destination sends an ICMP Echo Reply back to the source.

### Step 4 – Response Time

The source calculates how long the request and response took.

This time is commonly displayed in milliseconds (ms).

**Important:** A successful ping shows that ICMP communication is working. A failed ping does not always mean the destination is offline because firewalls and network policies may block ICMP messages.

## 8. Useful Linux Commands for MAC Address, ARP & ICMP

Linux provides commands to inspect MAC addresses, neighbor entries and network diagnostics.

Let's understand some useful commands.

### 1. Check MAC Address

```bash
ip link show
```

Displays network interfaces and their link-layer information.

**Example Output:**

```text
2: enp0s3:
    link/ether 08:00:27:12:34:56
    state UP
```

- `enp0s3` – Network interface name.
- `link/ether` – Ethernet MAC address.
- `08:00:27:12:34:56` – Example MAC address.
- `state UP` – Interface is enabled.

### 2. Display ARP / Neighbor Table

```bash
ip neigh show
```

Displays the IPv4 and IPv6 neighbor entries known to the system.

**Example Output:**

```text
192.168.1.1 dev enp0s3 lladdr 00:11:22:33:44:55 REACHABLE
192.168.1.20 dev enp0s3 lladdr AA:BB:CC:DD:EE:FF STALE
```

- `192.168.1.1` – Neighbor IP address.
- `dev enp0s3` – Network interface.
- `lladdr` – Link-layer address, commonly the MAC address.
- `REACHABLE` – Entry is considered recently reachable.
- `STALE` – Entry exists but has not been recently confirmed.

### 3. Check Neighbor Entry for a Specific IP

```bash
ip neigh show 192.168.1.1
```

Displays the neighbor information for the specified IP address.

Replace the address with the actual local device or gateway IP.

### 4. Test ARP Using arping

```bash
sudo arping -I enp0s3 192.168.1.1
```

Sends ARP requests to the specified local IPv4 address.

- `-I enp0s3` – Specifies the network interface.
- `192.168.1.1` – Example destination IP.

This command can help check whether a local IPv4 device responds to ARP requests.

**Note:** Replace the interface and IP address with values from your own network. The `arping` utility may need to be installed separately.

### 5. Test Network Response Using Ping

```bash
ping -c 4 192.168.1.1
```

Sends four ICMP Echo Requests to the destination.

**Example Output:**

```text
64 bytes from 192.168.1.1: icmp_seq=1 ttl=64 time=1.2 ms

4 packets transmitted, 4 received, 0% packet loss
```

This indicates that the destination responded to all four requests.

### 6. Display Traceroute Information

```bash
traceroute example.com
```

Displays the network hops between your computer and the destination.

Each hop represents a router or network device that responds to the probe.

**Note:** `traceroute` may need to be installed separately. Some networks block or limit traceroute responses, so missing hops do not always indicate a network failure.

## 9. MAC Address, ARP & ICMP in DevOps

These concepts are useful when working with servers and network infrastructure.

**1. Local Network Communication**

MAC addresses and ARP help devices communicate with other devices on the same local network.

**2. Network Troubleshooting**

ICMP-based tools such as ping help investigate network reachability and response times.

**3. Server Connectivity**

Understanding neighbor entries helps investigate local network address-resolution problems.

**4. Cloud Networking**

Understanding IP and link-layer communication helps when learning virtual networks, network interfaces and routing in cloud platforms.

**5. Infrastructure Monitoring**

Network diagnostic tools can help identify connectivity problems between servers and infrastructure components.

## 10. Key Takeaways

- A MAC address identifies a network interface on a local network link.
- MAC addresses are commonly represented using 48 bits.
- ARP resolves local IPv4 addresses into MAC addresses.
- ARP uses Request and Reply messages.
- ARP cache stores recently discovered address mappings.
- IPv6 uses Neighbor Discovery Protocol instead of ARP.
- ICMP supports network control, error reporting and diagnostics.
- Ping uses ICMP Echo Request and Echo Reply messages.
- Linux provides `ip link`, `ip neigh`, `arping` and `ping` for network inspection.

Understanding MAC Address, ARP and ICMP helps us understand local network delivery and troubleshoot communication problems.
