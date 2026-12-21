---
layout: post
title: "Routers, Switches, Modems & Access Points"
date: 2026-12-21 10:20:00 +0000
categories: [DevOps, Computer Networking]
tags: [networking, devices, router, switch]
mermaid: true
---

In a computer network, different devices work together to connect computers, servers, and other devices.

For example, when you connect your laptop or mobile phone to the internet, several networking devices may work together to provide that connection.

Four important networking devices are:

1. Router
2. Switch
3. Modem
4. Wireless Access Point (AP)

Let's understand what each device does and how they work together.

## 1. What Are Networking Devices?

**Networking Devices** are hardware components that connect computers and other devices, manage network communication, and help transfer data within or between networks.

Each networking device performs a different role.

For example:

- A switch connects multiple devices within a local network.
- A router connects different networks.
- A modem provides an interface to an ISP's connection technology.
- An access point allows wireless devices to connect to a network.

## 2. What Is a Router?

A **Router** is a networking device that connects different networks and forwards data between them.

Its main responsibility is to find a suitable path for data to reach its destination.

### How Does a Router Work?

Imagine you have a laptop connected to your home Wi-Fi.

When you open a website:

1. Your laptop sends network traffic towards the router.
2. The router receives the traffic.
3. It checks the destination IP address.
4. It forwards the traffic towards the internet through the appropriate network interface.
5. The response returns through the router.
6. The router forwards the response to your laptop.

### Router Diagram

```mermaid
flowchart LR
    L[Laptop]
    R[Router]
    I[Internet]
    S[Website Server]

    L <-->|Network Data| R
    R <-->|Internet Traffic| I
    I <-->|Request / Response| S
```

### Important Router Functions

- Connects different networks.
- Forwards IP packets using routing information.
- Maintains a routing table to select suitable paths.
- Often provides NAT (Network Address Translation).
- Can provide DHCP services to assign IP addresses.
- May include firewall features.

**Example:** A home router connects your home network to the internet.

## 3. What Is a Network Switch?

A **Network Switch** is a networking device that connects multiple devices within the same local network (LAN).

It allows connected devices to communicate with one another.

### How Does a Switch Work?

A switch uses MAC addresses to forward Ethernet frames to the correct connected device.

A **MAC Address (Media Access Control Address)** is an address associated with a network interface. It is mainly used for communication within a local network.

Let's understand with an example.

Imagine an office has:

- Computer A
- Computer B
- Computer C
- One network switch

All three computers are connected to the switch.

When Computer A sends data to Computer B:

1. Computer A sends an Ethernet frame to the switch.
2. The switch checks the destination MAC address.
3. It uses its MAC address table to identify the port connected to Computer B.
4. It forwards the frame through that port.

If the destination MAC address is not yet known, the switch may forward the frame through multiple ports in the same VLAN.

### Network Switch Diagram

```mermaid
flowchart TB
    SW[Network Switch]

    A[Computer A]
    B[Computer B]
    C[Computer C]
    P[Printer]

    A <--> SW
    B <--> SW
    C <--> SW
    P <--> SW
```

All connected devices can communicate through the switch, provided their network configuration allows it.

### Important Switch Functions

- Connects multiple devices in a LAN.
- Forwards Ethernet frames using MAC addresses.
- Learns MAC addresses and associates them with ports.
- Reduces unnecessary traffic by forwarding known unicast frames to the appropriate ports.
- Supports VLANs in managed switches.

**Example:** Office computers, printers, and servers can connect to the same network switch.

## 4. What Is a Modem?

A **Modem** is a device that converts signals so that data can travel through a particular communication medium used by an Internet Service Provider (ISP).

Modem stands for **Modulator-Demodulator**.

An **ISP (Internet Service Provider)** is a company that provides internet connectivity.

### How Does a Modem Work?

A modem communicates with the ISP's network using the technology supported by the internet connection.

For example, in a traditional cable internet connection:

1. The modem receives signals from the ISP.
2. It processes and converts the signals into data that network devices can use.
3. It sends the data towards the router or connected device.
4. When data is sent back, it processes the outgoing signals for the provider's network.

### Modem Diagram

```mermaid
flowchart LR
    ISP[ISP Network]
    M[Modem]
    R[Router]
    D[Local Devices]

    ISP <-->|Provider Connection| M
    M <-->|Network Connection| R
    R <-->|Network Data| D
```

### Common Types of Modems

- **DSL Modem:** Uses telephone-line-based broadband technology.
- **Cable Modem:** Uses cable television infrastructure.
- **Cellular Modem:** Uses mobile networks such as 4G or 5G.

**Important:** Fibre internet connections commonly use an **ONT (Optical Network Terminal)**. It converts optical signals from the fibre network into a usable network connection.

An ONT performs a similar access-connection role but is not technically the same as a traditional modem.

## 5. What Is a Wireless Access Point (AP)?

A **Wireless Access Point (AP)** is a networking device that allows wireless devices to connect to a wired network using Wi-Fi.

It acts as a connection point between wireless devices and the network.

### How Does an Access Point Work?

Imagine an office has a wired network connected through a switch.

Employees want to connect their laptops and mobile phones wirelessly.

The access point helps by:

1. Connecting to the wired network, usually through an Ethernet cable.
2. Broadcasting a Wi-Fi network.
3. Allowing wireless devices to connect.
4. Forwarding their network traffic to the wired network.

### Access Point Diagram

```mermaid
flowchart TB
    S[Network Switch]
    AP[Wireless Access Point]
    L[Laptop]
    M[Mobile Phone]
    T[Tablet]

    S <-->|Ethernet| AP
    AP <-->|Wi-Fi| L
    AP <-->|Wi-Fi| M
    AP <-->|Wi-Fi| T
```

### Important Access Point Functions

- Provides Wi-Fi connectivity.
- Connects wireless devices to a wired network.
- Extends wireless network coverage when deployed appropriately.
- Supports wireless security standards.
- Allows multiple wireless devices to connect.

**Example:** Offices, schools, hospitals, and public places use access points to provide Wi-Fi connectivity.

## 6. How Do These Devices Work Together?

Now let's understand how these devices can work together in a home or office network.

Imagine an office has an internet connection, several computers, and wireless devices.

Each device performs a different job.

1. The modem or ONT provides the connection to the ISP.
2. The router connects the local network to other networks, including the internet.
3. The switch connects multiple wired devices.
4. The access point allows wireless devices to connect.

### Complete Network Architecture

```mermaid
flowchart TB
    I[Internet]
    ISP[Internet Service Provider]
    M[Modem / ONT]
    R[Router]
    SW[Network Switch]
    AP[Wireless Access Point]

    PC1[Computer 1]
    PC2[Computer 2]
    SRV[Server]

    L[Laptop]
    MOB[Mobile]

    I <--> ISP
    ISP <--> M
    M <--> R
    R <--> SW

    SW <--> PC1
    SW <--> PC2
    SW <--> SRV
    SW <--> AP

    AP <--> L
    AP <--> MOB
```

This is one common example of a network setup.

**Note:** Not every network has separate devices for all these functions. Many home networking products combine a router, switch, and wireless access point into one device. Some ISP-provided devices also include the modem or ONT functionality.

## 7. Router vs Switch vs Modem vs Access Point

Let's compare all four devices.

| Feature | Router | Switch | Modem | Access Point |
|---|---|---|---|---|
| Main Purpose | Connects networks | Connects LAN devices | Provides ISP connection interface | Provides Wi-Fi access |
| Works With | IP addresses | MAC addresses | Provider connection technology | Wireless and wired networks |
| Main Function | Routes IP packets | Forwards Ethernet frames | Converts or processes signals | Connects wireless devices |
| Typical Connection | LAN to WAN | Device to device within LAN | ISP to network equipment | Wireless device to LAN |
| Example | Home router | Office switch | Cable modem | Office Wi-Fi AP |

## 8. Real-World Home and Office Network Example

Let's understand how these devices are used in everyday situations.

### Home Network

At home, you may have:

- One internet connection.
- One router with built-in Wi-Fi.
- Multiple mobile phones.
- Laptops and smart TVs.

Your home router may provide routing, switching, Wi-Fi, and DHCP services in a single device.

```mermaid
flowchart TB
    I[Internet]
    R[Home Router<br/>Wi-Fi + Routing + Switching]

    L[Laptop]
    M[Mobile]
    TV[Smart TV]

    I <--> R
    R <-->|Wi-Fi| L
    R <-->|Wi-Fi| M
    R <-->|Wi-Fi| TV
```

### Office Network

In a larger office, separate devices may be used.

For example:

- Router connects the office network to the internet.
- Switch connects computers and servers.
- Access points provide Wi-Fi connectivity.
- Modem or ONT provides the ISP connection.

This setup makes it easier to connect and manage multiple devices across the office network.

## 9. Where Are These Devices Used in DevOps?

Networking devices are important in DevOps because applications and servers need reliable network communication.

A DevOps engineer should understand:

- **Routers:** How traffic moves between different networks.
- **Switches:** How servers and other devices communicate within a LAN.
- **Modems and ONTs:** How an external internet connection reaches the network.
- **Access Points:** How wireless devices connect to the network.

For example, when deploying an application on a Linux server:

- The server connects to a network through a network interface.
- A switch may connect the server to the local network.
- A router provides connectivity to other networks.
- Firewall rules control which network traffic is allowed.

Understanding these devices helps when troubleshooting network connectivity and server communication.

## 10. Key Takeaways

- Networking devices help computers and other systems communicate.
- A router connects different networks and forwards IP packets.
- A switch connects devices within a LAN and forwards Ethernet frames using MAC addresses.
- A modem converts or processes signals for a particular ISP connection technology.
- An ONT provides a network connection through fibre-optic technology.
- An access point provides wireless connectivity to a network.
- Multiple networking functions can be combined into one physical device.
- Understanding these devices is important for network administration and DevOps.

These devices form the foundation of many home, office, and enterprise networks.
