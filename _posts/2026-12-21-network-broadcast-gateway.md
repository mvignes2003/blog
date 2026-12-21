---
layout: post
title: "Network, Broadcast & Gateway Addresses"
date: 2026-12-21 11:25:00 +0000
categories: [DevOps, Computer Networking]
tags: [networking, ip-addressing, network-address, broadcast, gateway]
mermaid: true
---

In the previous articles, we learned about IP addresses, subnet masks, CIDR and subnetting.

Now, let's understand three important addresses used in IPv4 networking:

- Network Address
- Broadcast Address
- Gateway Address

These addresses help devices identify their network, communicate with other devices and send data to different networks.

Let's understand each one with simple examples.

## 1. What is a Network Address?

A **Network Address** identifies a particular IP network or subnet.

It represents the network itself, not an individual device.

For example:

```text
IP Address:  192.168.1.10
Subnet Mask: 255.255.255.0
CIDR:        /24
```

For this configuration:

```text
Network Address: 192.168.1.0
```

The network address is calculated by performing a bitwise AND operation between the IP address and subnet mask.

In simple words, it identifies which network the device belongs to.

### Example

Consider the following network:

```text
Network: 192.168.1.0/24
```

The network address is:

```text
192.168.1.0
```

Devices in this subnet use addresses from the same network range.

## 2. What is a Broadcast Address?

A **Broadcast Address** is a special IPv4 address used to send a packet to all devices within a particular subnet.

Instead of sending separate packets to each device, a device can send one broadcast packet to the subnet's broadcast address.

For example:

```text
Network: 192.168.1.0/24
```

The broadcast address is:

```text
192.168.1.255
```

When a device sends an IPv4 broadcast packet to this address, it is intended for all devices in the local broadcast domain.

### Example

Consider these devices:

```text
Computer 1: 192.168.1.10
Computer 2: 192.168.1.20
Computer 3: 192.168.1.30
```

If Computer 1 sends a broadcast packet to:

```text
192.168.1.255
```

The packet is intended for all devices in that subnet.

**Important:**

- Broadcast communication is used in IPv4.
- Routers normally do not forward local broadcast traffic between networks.
- IPv6 does not use broadcast addresses; it uses multicast instead.

## 3. What is a Gateway Address?

A **Gateway** is a network device that forwards traffic from one network to another.

In a typical home or office network, the router acts as the default gateway.

For example:

```text
Computer IP: 192.168.1.10
Gateway:     192.168.1.1
```

When the computer wants to communicate with a device outside its local subnet, it sends the traffic to the default gateway.

The router then forwards the packet towards the destination network.

### Example

Imagine your computer wants to access a website on the Internet.

```text
Computer
192.168.1.10
     |
     v
Default Gateway
192.168.1.1
     |
     v
Internet
     |
     v
Web Server
```

The default gateway acts as the next hop for traffic that needs to leave the local network.

**Important:**

A gateway address is not automatically the first usable IP address.

The gateway can be configured with any suitable host address within the subnet, as long as the network design and configuration allow it.

## 4. Difference Between Network, Broadcast & Gateway Addresses

Let's compare these three addresses.

| Address Type | Purpose | Example |
|---|---|---|
| Network Address | Identifies the network | 192.168.1.0 |
| Broadcast Address | Sends IPv4 broadcast traffic to the subnet | 192.168.1.255 |
| Gateway Address | Forwards traffic to other networks | 192.168.1.1 |

Remember:

- Network address identifies the subnet.
- Broadcast address is used to reach all devices in the IPv4 broadcast domain.
- Gateway address helps devices communicate with other networks.

## 5. Finding Addresses in a /24 Network

Let's calculate the important addresses for this network.

```text
Network: 192.168.1.0/24
```

Subnet Mask:

```text
255.255.255.0
```

A `/24` network contains:

```text
Total Addresses = 2^8

                = 256
```

For a normal IPv4 subnet, two addresses are reserved:

- Network Address
- Broadcast Address

Therefore:

```text
Usable Host Addresses = 256 - 2

                      = 254
```

### Address Details

| Address Type | IP Address |
|---|---|
| Network Address | 192.168.1.0 |
| First Usable IP | 192.168.1.1 |
| Last Usable IP | 192.168.1.254 |
| Broadcast Address | 192.168.1.255 |
| Example Gateway | 192.168.1.1 |

Here, `192.168.1.1` is only an example gateway address. It is not automatically assigned as the gateway.

## 6. Finding Addresses in a /26 Subnet

Now let's understand another example using subnetting.

Consider:

```text
Network: 192.168.1.64/26
```

Subnet Mask:

```text
255.255.255.192
```

A `/26` subnet contains:

```text
Host Bits = 32 - 26

          = 6

Total Addresses = 2^6

                = 64
```

Two addresses are reserved for normal IPv4 subnet use.

Therefore:

```text
Usable Hosts = 64 - 2

             = 62
```

### Address Details

| Address Type | IP Address |
|---|---|
| Network Address | 192.168.1.64 |
| First Usable IP | 192.168.1.65 |
| Last Usable IP | 192.168.1.126 |
| Broadcast Address | 192.168.1.127 |
| Example Gateway | 192.168.1.65 |

The gateway address is an example. The actual gateway depends on the network configuration.

## 7. How Do Devices Use These Addresses?

Let's understand how a computer uses these addresses during communication.

### Scenario 1: Communicating Within the Same Network

Consider:

```text
Computer A: 192.168.1.10
Computer B: 192.168.1.20
Subnet:     192.168.1.0/24
```

Both computers belong to the same subnet.

Computer A can communicate directly with Computer B over the local network.

It does not need to send the traffic to the default gateway.

### Scenario 2: Communicating With Another Network

Consider:

```text
Computer A: 192.168.1.10
Gateway:    192.168.1.1

Destination:
203.0.113.10
```

The destination is outside the local subnet.

Computer A sends the packet to its default gateway.

The router then forwards it towards the destination using its routing information.

### Communication Flow

```mermaid
flowchart TD
    A["Computer A<br/>192.168.1.10"]
    B{"Destination in<br/>same subnet?"}
    C["Send directly<br/>through local network"]
    D["Send to Default Gateway<br/>192.168.1.1"]
    E["Router forwards packet<br/>towards destination"]

    A --> B
    B -->|Yes| C
    B -->|No| D
    D --> E
```

## 8. Checking Network and Gateway Information in Linux

Linux provides commands to inspect IP addresses, network routes and gateway information.

Let's practise using Ubuntu Server.

### Step 1: Check IP Address

```bash
ip addr
```

Example output:

```text
2: enp0s3:
    inet 192.168.1.10/24
```

Here:

- `192.168.1.10` is the assigned IP address.
- `/24` is the network prefix.

### Step 2: Check Network and Gateway Information

```bash
ip route
```

Example output:

```text
default via 192.168.1.1 dev enp0s3
192.168.1.0/24 dev enp0s3 proto kernel scope link
```

Understand the output:

| Output | Meaning |
|---|---|
| default | Default route |
| via 192.168.1.1 | Default gateway |
| dev enp0s3 | Network interface |
| 192.168.1.0/24 | Connected network |

### Step 3: Display Only the Default Gateway

```bash
ip route show default
```

Example output:

```text
default via 192.168.1.1 dev enp0s3
```

This displays the configured default route.

### Step 4: Check the Network Interface

```bash
ip -br addr
```

Example output:

```text
lo       UNKNOWN  127.0.0.1/8
enp0s3   UP       192.168.1.10/24
```

This displays network interfaces and their assigned IP addresses in a shorter format.

## 9. Common Mistakes in IP Address Configuration

When configuring IP addresses, beginners sometimes make these mistakes.

**1. Assigning a Network Address to a Device**

For a normal `/24` subnet:

```text
Network Address: 192.168.1.0
```

This address identifies the subnet and should not normally be assigned to an individual host.

**2. Assigning a Broadcast Address to a Device**

For the same subnet:

```text
Broadcast Address: 192.168.1.255
```

This address is reserved for IPv4 broadcast communication.

**3. Configuring an Incorrect Gateway**

The gateway must be a suitable, reachable address in the local subnet for a typical Ethernet network.

An incorrect gateway can prevent communication with other networks.

**4. Using an Incorrect Subnet Mask**

If a device has an incorrect subnet mask, it may incorrectly identify whether another IP address belongs to its local network.

This can cause communication problems.

## 10. Why Are These Addresses Important in DevOps?

Understanding these addresses is important when managing servers and cloud infrastructure.

**1. Server Configuration**

Linux servers need correct IP addresses, subnet prefixes and gateway configurations to communicate with other networks.

**2. Cloud Networking**

In AWS, VPCs and subnets use CIDR ranges to organize private IP addresses.

Route tables determine where network traffic should be forwarded.

**3. Network Troubleshooting**

When a server cannot access another network, checking its IP address and default gateway is an important troubleshooting step.

**4. Firewall Configuration**

Network addresses and subnet ranges are used when defining firewall rules and access restrictions.

## 11. Key Takeaways

- A Network Address identifies a particular IP network.
- A Broadcast Address is used to send IPv4 broadcast packets to devices in a subnet.
- A Gateway forwards traffic between different networks.
- The network and broadcast addresses are normally reserved in traditional IPv4 subnets.
- The gateway is configured separately and can use a suitable host IP.
- Linux commands such as `ip addr` and `ip route` help inspect network configuration.
- These concepts are important for Linux server management, cloud networking and troubleshooting.

Understanding network, broadcast and gateway addresses helps us configure IP networks correctly and troubleshoot communication problems.
