---
layout: post
title: "Routing Fundamentals"
date: 2026-12-23 10:00:00 +0000
categories: [DevOps, Computer Networking]
tags: [networking, routing, router, routing-table, default-gateway]
mermaid: true
---

## 1. What is Network Routing?

**Network Routing** is the process of selecting a path for data packets to travel from one network to another.

When a device communicates with another device on a different network, routers help forward the packets toward their destination.

For example, when a computer in an office accesses a website hosted on a remote server, the packets may pass through multiple routers before reaching the destination.

### Simple Example

```text
Computer
   |
   v
Office Router
   |
   v
Internet Router
   |
   v
Remote Server
```

Each router examines the destination IP address and decides where to forward the packet next.

## 2. Why is Routing Needed?

Devices connected to the same local network can usually communicate directly.

However, when devices belong to different networks, they need a way to send data between those networks.

Routing makes this communication possible.

### Real-World Example

Consider an office with two separate networks:

- Network A: `192.168.1.0/24`
- Network B: `192.168.2.0/24`

A computer in Network A wants to communicate with a server in Network B.

Since both devices belong to different networks, the computer sends the packet to its router.

The router forwards the packet toward Network B.

```mermaid
flowchart TD
    A["Computer A<br/>192.168.1.10"] --> B["Router"]
    B --> C["Network B<br/>192.168.2.0/24"]
    C --> D["Server<br/>192.168.2.20"]
```

Without routing between these networks, communication would not happen through the router.

## 3. How Routers Forward Packets

Routers use routing information to decide where packets should go.

When a router receives a packet, it generally performs these steps:

1. Receives the packet on an interface.
2. Reads the destination IP address.
3. Checks its routing table.
4. Selects the most specific matching route.
5. Determines the next hop and outgoing interface.
6. Forwards the packet if a valid route exists.

### Packet Forwarding Process

```mermaid
flowchart TD
    A["Packet Received"] --> B["Read Destination IP"]
    B --> C["Check Routing Table"]
    C --> D{"Matching Route Found?"}
    D -->|Yes| E["Select Best Route"]
    E --> F["Determine Next Hop"]
    F --> G["Forward Packet"]
    D -->|No| H["Drop Packet"]
```

**Important:** Routers generally use the longest prefix match when multiple routes match a destination. This means the route with the most specific network prefix is preferred.

## 4. What is a Routing Table?

A **Routing Table** is a collection of network routes maintained by a router or operating system.

It contains information about how to reach different destination networks.

A routing table commonly includes:

| Component | Meaning |
|---|---|
| Destination | Target network or IP address |
| Gateway / Next Hop | Router to which the packet should be forwarded |
| Genmask / Prefix | Identifies the destination network size |
| Interface | Network interface used to send packets |
| Metric | Route preference value used when comparing suitable routes |

The exact columns depend on the operating system and routing protocol.

### Example Routing Table

```text
Destination       Gateway         Genmask
192.168.1.0       0.0.0.0         255.255.255.0
192.168.2.0       192.168.1.1     255.255.255.0
0.0.0.0           192.168.1.1     0.0.0.0
```

Understanding the entries:

- `192.168.1.0/24` – Directly connected network.
- `192.168.2.0/24` – Reachable through gateway `192.168.1.1`.
- `0.0.0.0/0` – Default route used when no more specific route matches.

## 5. Default Gateway and Default Route

A **Default Gateway** is the router that a device uses to reach destinations outside its local network when no more specific route is available.

A **Default Route** is the routing table entry that specifies where packets should go when no more specific route matches.

For example:

```text
Device IP:       192.168.1.10
Subnet:          192.168.1.0/24
Default Gateway: 192.168.1.1
```

When the computer wants to communicate with `192.168.1.20`, it can send the packet directly within the local network.

When it wants to communicate with `8.8.8.8`, it sends the packet to its default gateway.

### Default Route Example

```text
Destination: 0.0.0.0/0
Gateway:     192.168.1.1
```

The `/0` prefix matches all IPv4 destinations. However, a more specific matching route takes priority.

For IPv6, the default route is:

```text
::/0
```

## 6. Directly Connected vs Remote Networks

Routing tables contain routes to both directly connected and remote networks.

### Directly Connected Network

A network is directly connected when it is configured on one of the device's network interfaces.

Example:

```text
Device IP: 192.168.1.10/24
Network:   192.168.1.0/24
```

The device can communicate with other addresses in this local subnet without sending the traffic to its default gateway.

### Remote Network

A remote network is not directly connected to the device.

The device needs a route through a gateway or another next hop to reach it.

Example:

```text
Remote Network: 192.168.2.0/24
Next Hop:       192.168.1.1
```

### Comparison

| Feature | Directly Connected | Remote Network |
|---|---|---|
| Connection | Configured on a local interface | Reached through another router |
| Next Hop | Usually not required | Usually required |
| Example | `192.168.1.0/24` | `192.168.2.0/24` |

## 7. Static Route Basics

A **Static Route** is a route manually configured by a network administrator.

It tells a router or operating system how to reach a particular network.

For example, suppose a Linux server needs to reach:

```text
Destination Network: 192.168.2.0/24
Gateway:             192.168.1.1
```

A static route can be added using:

```bash
sudo ip route add 192.168.2.0/24 via 192.168.1.1
```

This command adds a route through the specified gateway.

To view the route:

```bash
ip route
```

To remove the route:

```bash
sudo ip route del 192.168.2.0/24
```

**Note:** Routes added using the `ip route` command are normally temporary and may disappear after a reboot or network reconfiguration. Persistent routes require configuration through the operating system's network management system.

Static routing is useful for small networks and predictable network paths. Larger networks often use dynamic routing protocols to exchange route information automatically.

## 8. Routing Example – Same Network vs Different Network

Let's understand how routing works using two scenarios.

### Scenario 1: Same Network

Consider two computers:

```text
Computer A: 192.168.1.10/24
Computer B: 192.168.1.20/24
```

Both computers belong to the same subnet.

Computer A can communicate directly with Computer B through the local network.

```text
Computer A
192.168.1.10
     |
     v
 Local Network
     |
     v
Computer B
192.168.1.20
```

A router is not required for communication between these two devices when they are on the same local network.

### Scenario 2: Different Networks

Now consider:

```text
Computer A: 192.168.1.10/24
Server B:   192.168.2.20/24
Gateway:    192.168.1.1
```

These devices belong to different subnets.

Computer A sends the packet to its default gateway, which forwards it toward Network B.

```mermaid
flowchart LR
    A["Computer A<br/>192.168.1.10"] --> B["Router<br/>192.168.1.1"]
    B --> C["Network B<br/>192.168.2.0/24"]
    C --> D["Server B<br/>192.168.2.20"]
```

The router must have a valid route to Network B for the packet to reach the server.

## 9. Checking Routing Tables in Linux

Linux provides commands to inspect and troubleshoot routing information.

### 9.1 Display the Routing Table

```bash
ip route
```

This displays the IPv4 routing table.

Example output:

```text
default via 192.168.1.1 dev enp0s3
192.168.1.0/24 dev enp0s3 proto kernel scope link src 192.168.1.10
```

Understanding the output:

- `default` – Default route.
- `via 192.168.1.1` – Gateway address.
- `dev enp0s3` – Network interface.
- `192.168.1.0/24` – Directly connected network.
- `src 192.168.1.10` – Preferred source IP address for this route.

### 9.2 Display the IPv6 Routing Table

```bash
ip -6 route
```

This displays the IPv6 routes configured on the system.

### 9.3 Check the Route to a Specific Destination

```bash
ip route get 8.8.8.8
```

This shows how Linux would route traffic to the specified destination.

Example output:

```text
8.8.8.8 via 192.168.1.1 dev enp0s3 src 192.168.1.10
```

It indicates that traffic to `8.8.8.8` would use gateway `192.168.1.1` through interface `enp0s3`.

### 9.4 Check the Default Gateway

```bash
ip route show default
```

This displays the configured IPv4 default route.

### 9.5 Check the Network Interface

```bash
ip -br addr
```

This displays network interfaces and their assigned IP addresses in a compact format.

These commands are useful when diagnosing incorrect routes, gateway problems, and network connectivity issues.

## 10. Routing in DevOps and Cloud Environments

Routing is important when deploying and managing applications across different networks.

### 1. Cloud Networking

Cloud platforms use route tables to control traffic between virtual networks, subnets, gateways, and external networks.

### 2. Private and Public Subnets

In cloud environments, route tables determine whether subnet traffic stays within a private network or can reach external destinations through a configured gateway.

### 3. Application Connectivity

An application server may need routes to reach databases, APIs, storage systems, or other services hosted on separate networks.

### 4. Network Troubleshooting

DevOps engineers can inspect routing tables to identify incorrect gateways or missing routes when an application cannot reach another service.

### 5. Multi-Network Infrastructure

Organizations may use routers and routing protocols to connect office networks, data centers, and cloud environments.

## 11. Key Takeaways

- Routing moves packets between different networks.
- Routers use destination IP addresses and routing tables to forward packets.
- A routing table contains information about destination networks and next hops.
- A default route is used when no more specific route matches.
- Directly connected networks can be reached through local interfaces.
- Static routes are manually configured by administrators.
- Linux `ip route` commands help inspect and manage routes.
- Routing is an important part of cloud networking and application connectivity.
