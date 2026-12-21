---
layout: post
title: "Public vs Private IP Addresses"
date: 2026-12-21 11:05:00 +0000
categories: [DevOps, Computer Networking]
tags: [networking, ip, public-ip, private-ip]
mermaid: true
---

When a computer connects to a network, it uses an IP address to communicate with other devices.

There are two important types of IPv4 addresses:

- **Private IP:** Used inside a home, office, or private network.
- **Public IP:** Used for communication over the public internet.

Let's understand the difference using a real-world example and practice finding both addresses in Ubuntu Linux.

## 1. What Is a Private IP Address?

A **Private IP Address** is an IP address used inside a private network.

For example, when your laptop connects to your home Wi-Fi, your router may assign it a private IP address.

Example:

```text
192.168.1.10
```

Other devices in the same network may have:

```text
Laptop       → 192.168.1.10
Mobile       → 192.168.1.11
Server       → 192.168.1.12
```

These devices can communicate with one another using their private IP addresses, provided they have the appropriate network connectivity.

### Private IPv4 Ranges

There are three reserved private IPv4 ranges:

| Range | CIDR |
|---|---|
| 10.0.0.0 – 10.255.255.255 | 10.0.0.0/8 |
| 172.16.0.0 – 172.31.255.255 | 172.16.0.0/12 |
| 192.168.0.0 – 192.168.255.255 | 192.168.0.0/16 |

Examples:

```text
10.0.0.5
172.16.5.20
192.168.1.10
```

All three are private IPv4 addresses.

## 2. What Is a Public IP Address?

A **Public IP Address** is an IP address that can be routed across the public internet.

It allows internet-facing networks and services to communicate with other systems over the internet.

For example:

```text
8.8.8.8
```

This is a public IP address used by Google's public DNS service.

A public IP address may be assigned by an ISP or cloud provider.

### Characteristics of Public IP Addresses

- Globally unique among currently allocated public IP addresses.
- Routable across the public internet.
- Used by internet-facing services.
- May be static or dynamic depending on the provider.

## 3. How Do Public and Private IP Addresses Work Together?

Let's take a home network as an example.

Your laptop, mobile, and other devices use private IP addresses.

Your router connects the private network to the internet.

The router commonly uses NAT to allow multiple devices to share an internet connection.

### Home Network Example

```mermaid
flowchart TB
    I[Public Internet]
    R["Home Router<br/>NAT"]
    L["Laptop<br/>192.168.1.10"]
    M["Mobile<br/>192.168.1.11"]
    S["Server<br/>192.168.1.12"]

    I <-->|Internet Connection| R
    R <-->|Private Network| L
    R <-->|Private Network| M
    R <-->|Private Network| S

    R --- P["Public IP<br/>198.51.100.25"]
```

The public IP shown here is an example address from a range reserved for documentation. It is not a real public internet address.

The router uses its internet-facing address to communicate with external networks.

## 4. What Is NAT?

**NAT (Network Address Translation)** is a networking technique that translates IP addresses between networks.

It commonly allows devices with private IP addresses to access the internet using a public IP address.

### How Does NAT Work?

Imagine your laptop has this private IP:

```text
192.168.1.10
```

You open a website.

The communication works approximately like this:

1. Your laptop sends a request to the router.
2. The router translates the source IP address to its public IP address.
3. The router keeps track of the connection.
4. The website sends a response back to the router.
5. The router forwards the response to your laptop.

### NAT Communication

```mermaid
sequenceDiagram
    participant L as Laptop
    participant R as Router (NAT)
    participant W as Website

    L->>R: Request from 192.168.1.10
    Note over R: Translates source IP
    R->>W: Request using public IP
    W-->>R: Response to public IP
    Note over R: Finds matching connection
    R-->>L: Forwards response to laptop
```

**Important:** In many home networks, PAT (Port Address Translation), also called NAT Overload, allows multiple devices to share one public IPv4 address by tracking connections using port numbers.

## 5. Find Your Private IP Address in Ubuntu

Now let's practice.

Open your Ubuntu terminal and run:

```bash
ip addr
```

This command displays network interfaces and their assigned IP addresses.

Example output:

```text
2: enp0s3:
    inet 192.168.1.10/24
    inet6 fe80::a00:27ff:fe12:3456/64
```

Here:

- `enp0s3` is the network interface name.
- `192.168.1.10` is an IPv4 address.
- `/24` represents the network prefix length.
- `fe80::...` is an IPv6 link-local address.

To get a shorter output, run:

```bash
hostname -I
```

Example:

```text
192.168.1.10
```

Your actual IP address will depend on your network configuration.

**Note:** `hostname -I` can display multiple addresses if your system has multiple network interfaces or IP configurations.

## 6. Find Your Public IP Address

To check the public IPv4 address observed by an external service, run:

```bash
curl -4 https://api.ipify.org
```

Example output:

```text
198.51.100.25
```

This is an example address from a documentation-only range.

For IPv6, run:

```bash
curl -6 https://api64.ipify.org
```

This works only when your network has working IPv6 connectivity.

### What Happens Here?

- `curl` sends an HTTP request to the external service.
- The service observes the source IP address of your connection.
- It returns that address as the response.

The returned address may belong to your router or an ISP-level shared connection rather than directly to your computer.

## 7. Check Network Connectivity

Finding an IP address is not enough. We should also check whether the network is working.

### Check Connectivity Using an IP Address

```bash
ping -c 4 8.8.8.8
```

This checks whether your system can reach Google's public DNS IP address.

Example successful output:

```text
4 packets transmitted, 4 received, 0% packet loss
```

This indicates that all four ping requests received replies.

### Check Connectivity Using a Domain Name

```bash
ping -c 4 google.com
```

This checks both DNS resolution and network connectivity.

### Understand the Results

| Result | Possible Meaning |
|---|---|
| Both commands work | IP connectivity and DNS are working |
| IP works, domain fails | Possible DNS resolution problem |
| Both fail | Possible network, routing, or firewall problem |

**Note:** Some networks block ICMP traffic. Therefore, a failed ping alone does not always mean that a service is unavailable.

## 8. What Is CGNAT?

**CGNAT (Carrier-Grade Network Address Translation)** is a technique used by some Internet Service Providers (ISPs) to allow multiple customers to share public IPv4 addresses.

Because public IPv4 addresses are limited, some ISPs use CGNAT to conserve addresses.

### How Does CGNAT Work?

1. Your home router receives an IP address from the ISP's shared address range.
2. The ISP performs another layer of NAT.
3. Multiple customers may share the same public IPv4 address.

### CGNAT Network Diagram

```mermaid
flowchart TB
    D1["Home Network A"]
    D2["Home Network B"]
    R1["Router A"]
    R2["Router B"]
    C["ISP CGNAT"]
    P["Shared Public IP"]
    I["Internet"]

    D1 <--> R1
    D2 <--> R2
    R1 <--> C
    R2 <--> C
    C <--> P
    P <--> I
```

### Important CGNAT Address Range

The IPv4 range reserved for shared address space used by CGNAT is:

```text
100.64.0.0/10
```

This range is different from the three private IPv4 ranges discussed earlier.

### Why Does CGNAT Matter?

Suppose you want to access your Ubuntu Server from outside your home network.

Normally, you might configure port forwarding on your router.

However, if your ISP uses CGNAT, normal inbound port forwarding on your home router may not work because the ISP also controls the outer network translation.

This can affect:

- Hosting applications from home.
- Remote SSH access.
- Accessing home servers from outside.
- Some peer-to-peer connections.

## 9. Public and Private IP Addresses in DevOps

Public and private IP addresses are commonly used when deploying applications and managing cloud infrastructure.

Consider an application hosted in AWS.

### Example Cloud Network

```mermaid
flowchart TB
    U["Internet Users"]
    LB["Public Load Balancer"]
    W["Web Server<br/>Private IP"]
    A["Application Server<br/>Private IP"]
    D[("Database Server<br/>Private IP")]

    U --> LB
    LB --> W
    W --> A
    A --> D
```

In this architecture:

- Internet users access the public load balancer.
- The web server communicates with the application server through private networking.
- The database is kept inside the private network.
- Security rules control which components can communicate.

### Common DevOps Tasks

| Task | IP Usage |
|---|---|
| SSH into a server | Public or private IP, depending on network access |
| Application communication | Usually private IP |
| Database connection | Usually private IP |
| Public website access | Public IP or public load balancer |
| Server monitoring | Private network communication is common |

### Example: Connect to a Linux Server

```bash
ssh username@192.168.1.100
```

This works when your computer can reach that server's private network and SSH access is allowed.

## 10. Key Takeaways

- Private IP addresses are used inside private networks.
- Public IP addresses are routable across the public internet.
- NAT allows private network devices to communicate with the internet.
- PAT allows multiple devices to share a public IPv4 address using port numbers.
- CGNAT is used by some ISPs to share public IPv4 addresses.
- `ip addr` and `hostname -I` help identify local IP addresses.
- `curl` can show the public IP observed by an external service.
- Understanding IP addressing is important for Linux servers, AWS, and application deployment.

Understanding public and private IP addresses helps DevOps engineers configure servers, manage cloud networks, and troubleshoot connectivity problems.
