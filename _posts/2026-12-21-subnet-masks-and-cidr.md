---
layout: post
title: "Subnet Masks and CIDR"
date: 2026-12-21 11:15:00 +0000
categories: [DevOps, Computer Networking]
tags: [networking, subnet-mask, cidr, ip-addressing]
mermaid: true
---

An IP address identifies a network interface and helps devices communicate over a network.

But when devices communicate, we also need to identify:

- Which part of an IP address represents the network?
- Which part represents the host?
- How many IP addresses are available in a network?

This is where **Subnet Masks** and **CIDR** are used.

In this article, we will understand how subnet masks and CIDR work with simple examples.

## 1. What is a Subnet Mask?

A **Subnet Mask** is a 32-bit number used with an IPv4 address to identify the network portion and the host portion.

In simple words:

- Network portion identifies the network.
- Host portion identifies a device or interface within that network.

For example:

```text
IP Address:  192.168.1.10
Subnet Mask: 255.255.255.0
```

Here:

- `192.168.1` represents the network portion.
- `10` represents the host portion.

The subnet mask helps a device determine whether another IP address belongs to the same local network or a different network.

## 2. How Does a Subnet Mask Work?

An IPv4 address contains 32 bits, divided into four groups called octets.

Each octet contains 8 bits.

A subnet mask also contains 32 bits.

In a subnet mask:

- `1` bits represent the network portion.
- `0` bits represent the host portion.

Let's understand with an example.

**IP Address:**

```text
192.168.1.10
```

**Subnet Mask:**

```text
255.255.255.0
```

Their binary representation:

```text
IP Address:
11000000.10101000.00000001.00001010

Subnet Mask:
11111111.11111111.11111111.00000000
```

Here:

- First 24 bits represent the network portion.
- Remaining 8 bits represent the host portion.

This is why the subnet mask `255.255.255.0` is also written as `/24`.

## 3. What is CIDR?

CIDR stands for **Classless Inter-Domain Routing**.

CIDR is a method used to represent IP network ranges using a prefix length.

Instead of writing a complete subnet mask, we can use a shorter notation.

For example:

```text
IP Address: 192.168.1.10
Subnet Mask: 255.255.255.0
```

The same information can be written using CIDR notation:

```text
192.168.1.10/24
```

Here, `/24` means the first 24 bits are used for the network portion.

The remaining 8 bits are used for the host portion.

**Important:** CIDR prefix length can range from `/0` to `/32` for IPv4.

## 4. Common CIDR Notations

Different CIDR prefix lengths represent different network sizes.

Here are some commonly used examples:

| CIDR | Subnet Mask | Total IPv4 Addresses |
|---|---|---:|
| /8 | 255.0.0.0 | 16,777,216 |
| /16 | 255.255.0.0 | 65,536 |
| /24 | 255.255.255.0 | 256 |
| /25 | 255.255.255.128 | 128 |
| /26 | 255.255.255.192 | 64 |
| /27 | 255.255.255.224 | 32 |
| /28 | 255.255.255.240 | 16 |
| /30 | 255.255.255.252 | 4 |

For traditional IPv4 subnets, the network and broadcast addresses are reserved.

For example, a `/24` network contains 256 total addresses, normally providing 254 usable host addresses.

**Remember:**

- Smaller prefix number means a larger network.
- Larger prefix number means a smaller network.

For example:

```text
/24 = 256 total addresses
/25 = 128 total addresses
/26 = 64 total addresses
```

## 5. Understanding CIDR with an Example

Let's take this example:

```text
192.168.1.10/24
```

Break it down:

| Part | Meaning |
|---|---|
| 192.168.1.10 | IPv4 address |
| /24 | Network prefix length |
| 255.255.255.0 | Subnet mask |
| 24 bits | Network portion |
| 8 bits | Host portion |

The `/24` prefix means:

```text
Network Bits = 24
Host Bits    = 8
```

Total IPv4 addresses:

```text
2^8 = 256
```

Therefore, this subnet contains 256 total IPv4 addresses.

For a normal `/24` subnet:

```text
Network Address:   192.168.1.0
First Usable IP:   192.168.1.1
Last Usable IP:    192.168.1.254
Broadcast Address: 192.168.1.255
```

We will understand network, broadcast and gateway addresses in detail in the upcoming topic.

## 6. Understanding CIDR Conversion

Let's understand how a CIDR prefix becomes a subnet mask.

### Example 1: /24

```text
CIDR: /24

Binary Subnet Mask:
11111111.11111111.11111111.00000000

Decimal Subnet Mask:
255.255.255.0
```

### Example 2: /16

```text
CIDR: /16

Binary Subnet Mask:
11111111.11111111.00000000.00000000

Decimal Subnet Mask:
255.255.0.0
```

### Example 3: /25

```text
CIDR: /25

Binary Subnet Mask:
11111111.11111111.11111111.10000000

Decimal Subnet Mask:
255.255.255.128
```

The prefix number tells us how many `1` bits are present in the subnet mask.

For example:

```text
/24 = 24 ones
/25 = 25 ones
/16 = 16 ones
```

## 7. Visual Understanding of Network and Host Portions

Let's understand how `/24` divides an IPv4 address.

```mermaid
flowchart TD
    A["IPv4 Address: 192.168.1.10/24"]
    A --> B["Network Portion"]
    A --> C["Host Portion"]
    B --> D["First 24 Bits<br/>192.168.1"]
    C --> E["Remaining 8 Bits<br/>10"]
```

The network portion identifies the network, while the host portion identifies an address within that network.

## 8. Checking IP Address and CIDR in Linux

Linux provides commands to view IP addresses and network information.

Let's practise using Ubuntu Server.

### Step 1: Check IP Address

```bash
ip addr
```

This displays network interfaces and their IP addresses.

Example output:

```text
2: enp0s3:
    inet 192.168.1.10/24
```

Here:

- `enp0s3` is the network interface name.
- `192.168.1.10` is the IPv4 address.
- `/24` is the CIDR prefix.

### Step 2: Display IP Address in Short Format

```bash
ip -br addr
```

Example output:

```text
lo       UNKNOWN  127.0.0.1/8
enp0s3   UP       192.168.1.10/24
```

### Step 3: Check Routing Information

```bash
ip route
```

Example output:

```text
default via 192.168.1.1 dev enp0s3
192.168.1.0/24 dev enp0s3 proto kernel scope link
```

Here:

- `192.168.1.0/24` represents the connected network.
- `192.168.1.1` is the default gateway.
- `enp0s3` is the network interface.

### Step 4: Calculate Subnet Information

Linux has an optional utility called `ipcalc` that helps calculate subnet information.

Install it on Ubuntu:

```bash
sudo apt update
sudo apt install ipcalc
```

Now run:

```bash
ipcalc 192.168.1.10/24
```

It displays information such as:

- Network address
- Subnet mask
- Broadcast address
- Host range
- Number of addresses

This tool is useful when working with IP addressing and subnetting.

## 9. Why Are Subnet Masks and CIDR Important in DevOps?

Subnet masks and CIDR are important when working with servers, cloud infrastructure and network configurations.

**1. AWS VPC**

When creating an Amazon VPC, CIDR notation defines the private IP address range for the virtual network.

Example:

```text
VPC CIDR: 10.0.0.0/16
```

**2. Creating Subnets**

A larger network can be divided into smaller networks.

Example:

```text
VPC: 10.0.0.0/16

Subnet 1: 10.0.1.0/24
Subnet 2: 10.0.2.0/24
Subnet 3: 10.0.3.0/24
```

**3. Firewall Rules**

CIDR notation can specify which IP addresses are allowed to access a server or service.

Example:

```text
192.168.1.0/24
```

This represents the entire `192.168.1.x` subnet.

**4. Network Routing**

Routers use network prefixes to determine where packets should be forwarded.

Understanding CIDR helps when configuring routes and troubleshooting network connectivity.

## 10. Key Takeaways

- A subnet mask separates the network and host portions of an IPv4 address.
- IPv4 addresses contain 32 bits.
- CIDR stands for Classless Inter-Domain Routing.
- CIDR uses prefix notation such as `/24`, `/16` and `/26`.
- `/24` represents 24 network bits and 8 host bits.
- A `/24` subnet contains 256 total IPv4 addresses.
- Linux commands such as `ip addr` and `ip route` help inspect network configuration.
- CIDR is widely used in cloud networking, routing and firewall configurations.

Understanding subnet masks and CIDR is an important step before learning how to divide networks into smaller subnets.
