---
layout: post
title: "Subnetting Practice"
date: 2026-12-21 11:20:00 +0000
categories: [DevOps, Computer Networking]
tags: [networking, subnetting, cidr, ip-addressing]
mermaid: true
---

In the previous article, we learned about subnet masks and CIDR notation.

Now, let's understand how to divide a large network into smaller networks.

This process is called **Subnetting**.

Subnetting is an important networking skill used in server management, cloud computing, and network security.

In this article, we will learn subnetting step by step using practical examples.

## 1. What is Subnetting?

**Subnetting** is the process of dividing a large IP network into smaller networks called subnets.

Each subnet works as a separate network.

For example, consider this network:

```text
192.168.1.0/24
```

Instead of using this entire network as one subnet, we can divide it into smaller subnets.

```text
Original Network:
192.168.1.0/24

Divided into:

Subnet 1: 192.168.1.0/25
Subnet 2: 192.168.1.128/25
```

Now, the original network is divided into two smaller networks.

## 2. Why Do We Need Subnetting?

Subnetting helps organizations manage their networks efficiently.

Some important benefits are:

**1. Better Network Management**

We can separate devices into different networks based on their purpose.

For example:

- Development network
- Production network
- Database network
- Office network

**2. Better Network Security**

Different subnets can have different firewall rules and access restrictions.

For example, a database subnet can be restricted so that only authorized application servers can access it.

**3. Efficient IP Address Usage**

Subnetting helps allocate IP addresses according to the requirements of each network.

**4. Network Organization**

It makes large networks easier to manage and troubleshoot.

## 3. How Does Subnetting Work?

Subnetting works by borrowing bits from the host portion of an IP address and using them to create additional network bits.

Let's understand with an example.

Original network:

```text
192.168.1.0/24
```

Here:

```text
Network Bits: 24
Host Bits:     8
```

A `/24` network contains:

```text
2^8 = 256 total addresses
```

If we change the prefix from `/24` to `/25`, we borrow one bit from the host portion.

Now:

```text
Network Bits: 25
Host Bits:     7
```

Total addresses in each subnet:

```text
2^7 = 128
```

Therefore, the original `/24` network can be divided into two `/25` subnets.

## 4. Understanding Block Size

**Block Size** tells us how many IP addresses are present in each subnet.

For a given IPv4 prefix:

```text
Block Size = 2^(32 - Prefix Length)
```

Let's see some examples.

| CIDR | Host Bits | Block Size |
|---|---:|---:|
| /24 | 8 | 256 |
| /25 | 7 | 128 |
| /26 | 6 | 64 |
| /27 | 5 | 32 |
| /28 | 4 | 16 |
| /29 | 3 | 8 |
| /30 | 2 | 4 |

For ordinary IPv4 LAN subnets, two addresses are normally reserved:

- Network address
- Broadcast address

Therefore:

```text
Usable Hosts = Total Addresses - 2
```

For example:

```text
/26 = 64 total addresses

Usable Hosts = 64 - 2
             = 62
```

Note: `/31` is commonly used for point-to-point links, where both addresses can be used. `/32` represents a single IPv4 address.

## 5. Subnetting a /24 Network into Two Subnets

Let's take our first practical example.

Original network:

```text
192.168.1.0/24
```

We want to divide this network into two equal subnets.

### Step 1: Borrow One Bit

Original prefix:

```text
/24
```

New prefix:

```text
/25
```

We borrowed one bit from the host portion.

### Step 2: Calculate Block Size

```text
Block Size = 2^(32 - 25)

           = 2^7

           = 128
```

Each subnet contains 128 total addresses.

### Step 3: Identify the Subnets

The block size is 128.

Start with the first network address and add 128 to find the next subnet.

| Details | Subnet 1 | Subnet 2 |
|---|---|---|
| Network Address | 192.168.1.0 | 192.168.1.128 |
| First Usable IP | 192.168.1.1 | 192.168.1.129 |
| Last Usable IP | 192.168.1.126 | 192.168.1.254 |
| Broadcast Address | 192.168.1.127 | 192.168.1.255 |
| CIDR | /25 | /25 |
| Total Addresses | 128 | 128 |
| Usable Hosts | 126 | 126 |

Now the original `/24` network has been divided into two `/25` subnets.

## 6. Subnetting a /24 Network into Four Subnets

Now let's divide the same network into four equal subnets.

Original network:

```text
192.168.1.0/24
```

To create four subnets, we need to borrow two bits.

```text
2^2 = 4 subnets
```

New prefix:

```text
/24 + 2 = /26
```

### Step 1: Calculate Block Size

```text
Block Size = 2^(32 - 26)

           = 2^6

           = 64
```

Each subnet contains 64 total addresses.

### Step 2: Identify the Subnets

Start at `.0` and increase by 64.

| Subnet | Network Address | Usable IP Range | Broadcast |
|---|---|---|---|
| 1 | 192.168.1.0/26 | .1 – .62 | .63 |
| 2 | 192.168.1.64/26 | .65 – .126 | .127 |
| 3 | 192.168.1.128/26 | .129 – .190 | .191 |
| 4 | 192.168.1.192/26 | .193 – .254 | .255 |

Each subnet contains:

```text
Total Addresses = 64

Usable Hosts = 64 - 2

             = 62
```

## 7. Subnetting a /24 Network into Eight Subnets

Let's divide the original `/24` network into eight equal subnets.

### Step 1: Calculate the New Prefix

We need eight subnets.

```text
2^3 = 8
```

Therefore, we borrow three bits.

```text
New Prefix = /24 + 3

           = /27
```

### Step 2: Calculate Block Size

```text
Block Size = 2^(32 - 27)

           = 2^5

           = 32
```

Each subnet contains 32 total addresses.

### Step 3: Identify the Subnets

Increase the last octet by 32 each time.

| Subnet | Network Address | Usable IP Range | Broadcast |
|---|---|---|---|
| 1 | 192.168.1.0/27 | .1 – .30 | .31 |
| 2 | 192.168.1.32/27 | .33 – .62 | .63 |
| 3 | 192.168.1.64/27 | .65 – .94 | .95 |
| 4 | 192.168.1.96/27 | .97 – .126 | .127 |
| 5 | 192.168.1.128/27 | .129 – .158 | .159 |
| 6 | 192.168.1.160/27 | .161 – .190 | .191 |
| 7 | 192.168.1.192/27 | .193 – .222 | .223 |
| 8 | 192.168.1.224/27 | .225 – .254 | .255 |

Each subnet contains:

```text
Total Addresses = 32

Usable Hosts = 32 - 2

             = 30
```

## 8. Understanding Subnetting Visually

Let's see how a `/24` network can be divided into smaller networks.

```mermaid
flowchart TD
    A["192.168.1.0/24"]
    A --> B["192.168.1.0/25"]
    A --> C["192.168.1.128/25"]
    B --> D["192.168.1.0/26"]
    B --> E["192.168.1.64/26"]
    C --> F["192.168.1.128/26"]
    C --> G["192.168.1.192/26"]
```

A `/24` network can be divided into:

- Two `/25` subnets
- Four `/26` subnets
- Eight `/27` subnets

Each division creates smaller networks with fewer available addresses.

## 9. Using ipcalc for Subnetting in Linux

Calculating subnet ranges manually is useful for learning.

However, in real-world networking, tools can help us verify our calculations.

One such tool is `ipcalc`.

### Step 1: Install ipcalc

On Ubuntu Server:

```bash
sudo apt update
sudo apt install ipcalc
```

### Step 2: Calculate a /24 Network

```bash
ipcalc 192.168.1.0/24
```

This displays the network address, subnet mask, broadcast address and host information.

### Step 3: Calculate a /25 Network

```bash
ipcalc 192.168.1.0/25
```

### Step 4: Calculate a /26 Network

```bash
ipcalc 192.168.1.0/26
```

### Step 5: Calculate Another Subnet

```bash
ipcalc 192.168.1.128/26
```

Compare the results and observe how the network and broadcast addresses change.

## 10. Subnetting in DevOps and Cloud Computing

Subnetting is widely used when designing cloud networks and managing servers.

### 1. AWS VPC

In AWS, a Virtual Private Cloud (VPC) is created using a CIDR range.

Example:

```text
VPC CIDR: 10.0.0.0/16
```

This provides a private IPv4 address range for the virtual network.

### 2. Creating AWS Subnets

A VPC can be divided into smaller subnets.

Example:

```text
VPC: 10.0.0.0/16

Public Subnet:
10.0.1.0/24

Private Subnet:
10.0.2.0/24

Database Subnet:
10.0.3.0/24
```

These are separate IP ranges within the VPC.

In AWS, subnets are associated with Availability Zones, and route tables and security controls determine how traffic flows.

### 3. Network Security

Different subnets can have different security rules.

For example:

- Public-facing servers can be placed in public subnets.
- Application servers can be placed in private subnets.
- Database servers can be isolated in private subnets.

### 4. Infrastructure Automation

When using Terraform or other infrastructure automation tools, CIDR ranges are used to define VPCs and subnets.

Understanding subnetting helps avoid overlapping IP ranges and network configuration problems.

## 11. Key Takeaways

- Subnetting divides a large network into smaller networks.
- Subnets help organize devices and manage network security.
- Subnetting works by borrowing bits from the host portion.
- Block size tells us the total number of addresses in a subnet.
- A `/24` network can be divided into two `/25`, four `/26` or eight `/27` subnets.
- `ipcalc` helps calculate and verify subnet information.
- Subnetting is important in AWS VPC, cloud networking and infrastructure automation.

Subnetting is an essential skill for understanding how IP networks are organized and managed.
