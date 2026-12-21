---
layout: post
title: "LAN, WAN & MAN"
date: 2026-12-21 10:05:00 +0000
categories: [DevOps, Computer Networking]
tags: [networking, lan, wan, man]
mermaid: true
---

Computer networks connect devices so they can communicate and share information.

But not all networks cover the same geographical area.

Some networks connect devices inside a home or office, while others connect devices across cities or countries.

Based on the geographical area they cover, networks are commonly classified into three types:

- LAN – Local Area Network
- MAN – Metropolitan Area Network
- WAN – Wide Area Network

Let's understand each one.

## 1. What Is LAN?

**LAN (Local Area Network)** is a network that connects devices within a limited geographical area.

It is commonly used in:

- Homes
- Offices
- Schools
- Colleges
- Computer laboratories
- Small buildings

For example:

Imagine a computer laboratory with 30 computers.

All computers are connected to the same local network through network switches.

Students can share files, access printers and communicate with other devices within that network.

This is an example of a LAN.

### LAN Network Diagram

```mermaid
flowchart TD
    R["Router"] --> S["Network Switch"]
    S --> A["Computer 1"]
    S --> B["Computer 2"]
    S --> C["Computer 3"]
    S --> D["Printer"]
```

### Characteristics of LAN

- Covers a limited geographical area.
- Usually managed by one organization or individual.
- Commonly provides high-speed communication within the local network.
- Uses Ethernet cables or Wi-Fi.
- Allows connected devices to share resources.
- Is generally easier to manage than larger networks.

### Example

Your home Wi-Fi network is a common example of a LAN.

Your laptop, mobile phone, smart TV and other connected devices communicate through the local network.

## 2. What Is WAN?

**WAN (Wide Area Network)** is a network that connects devices or smaller networks across large geographical areas.

It can connect networks across:

- Cities
- States
- Countries
- Continents

For example:

Imagine a company has offices in Chennai, Bengaluru and Mumbai.

Each office has its own local network.

A WAN connects these office networks so employees can access shared company resources.

WAN connections may use leased lines, fibre-optic connections, VPNs and other service-provider technologies.

### WAN Network Diagram

```mermaid
flowchart LR
    A["Chennai Office<br/>LAN"] --> R["WAN Network"]
    B["Bengaluru Office<br/>LAN"] --> R
    C["Mumbai Office<br/>LAN"] --> R
```

### Characteristics of WAN

- Covers large geographical areas.
- Connects multiple smaller networks.
- Uses communication infrastructure provided by network operators and service providers.
- May use leased lines, fibre connections, VPNs and other technologies.
- Can involve multiple network providers.
- Is generally more complex to manage than a typical LAN.

### Example

The Internet is the most common example of a WAN.

It connects millions of networks around the world.

However, the Internet is not the only WAN. Private company networks can also connect offices across different geographical locations.

## 3. What Is MAN?

**MAN (Metropolitan Area Network)** is a network that connects multiple local networks across a city or metropolitan area.

It is generally larger than a typical LAN but smaller than a WAN.

For example:

Imagine a university has multiple campuses in different parts of the same city.

Each campus has its own LAN.

A MAN can connect these campus networks so they can share information and resources.

### MAN Network Diagram

```mermaid
flowchart TD
    A["College Campus 1<br/>LAN"] --> M["Metropolitan Network"]
    B["College Campus 2<br/>LAN"] --> M
    C["College Campus 3<br/>LAN"] --> M
```

### Characteristics of MAN

- Covers a city or metropolitan area.
- Connects multiple LANs.
- Can be used by educational institutions, government offices and businesses.
- May use fibre-optic connections.
- Can be managed by a single organization or a network service provider.
- Usually requires more network infrastructure than a single LAN.

### Example

A city-wide network connecting different government offices is an example of a MAN.

## 4. Difference Between LAN, MAN and WAN

Let's compare all three network types.

| Feature | LAN | MAN | WAN |
|---|---|---|---|
| Full Form | Local Area Network | Metropolitan Area Network | Wide Area Network |
| Coverage | Limited local area | City or metropolitan area | Large geographical area |
| Example | Home or office network | City-wide campus network | Internet or private company network |
| Speed | Commonly high within the local network | Depends on infrastructure | Depends on connection and distance |
| Ownership | Often privately managed | Private or service-provider managed | May involve multiple organizations and providers |
| Complexity | Usually low | Medium to high | Usually high |

**Important:** These are general comparisons. Actual network speed depends on the technology, bandwidth, equipment and service provider. A WAN connection can also provide very high speeds.

### Network Coverage Comparison

```mermaid
flowchart TD
    A["LAN<br/>Home or Office"] --> B["MAN<br/>Across a City"]
    B --> C["WAN<br/>Across Countries"]
```

The diagram shows the general increase in geographical coverage.

It does not mean every MAN or WAN is built by directly combining the network type below it.

## 5. Real-World Examples

Let's understand these network types using practical situations.

### Example 1: Home Network – LAN

Imagine your home has:

- One laptop.
- Two mobile phones.
- One smart TV.
- One Wi-Fi router.

All these devices connect to the same local network.

This is a LAN.

### Example 2: College Network – LAN

A college has:

- Computer laboratories.
- Administrative computers.
- Faculty computers.
- Network printers.

These devices communicate through the college's internal network.

This is a LAN.

### Example 3: Multiple Campuses – MAN

Imagine a college operates three campuses in different areas of the same city.

Each campus has its own LAN.

A metropolitan network connects these campuses.

This is an example of a MAN.

### Example 4: Company Branches – WAN

A company operates offices in:

- Chennai.
- Bengaluru.
- Hyderabad.
- Mumbai.

Each office has a local network.

A WAN connects these networks so employees can access company services across locations.

## 6. Where Are LAN, MAN and WAN Used in DevOps?

Networking knowledge is important for DevOps engineers because applications and servers communicate across different networks.

### LAN in DevOps

- Connecting local development machines.
- Communicating with servers inside an office.
- Accessing internal databases.
- Testing applications within a local network.

### MAN in DevOps

- Connecting servers and systems across different campuses or city locations.
- Supporting communication between multiple office networks.
- Providing connectivity between infrastructure located in different parts of a city.

### WAN in DevOps

- Connecting cloud environments and company networks.
- Accessing remote servers.
- Connecting distributed application environments.
- Supporting communication between different geographical locations.

For example, a developer working in Chennai may deploy an application to a cloud server hosted in another region.

The communication happens through network infrastructure that can span large geographical areas.

## Key Takeaways

- LAN connects devices within a limited geographical area.
- MAN connects multiple networks across a city.
- WAN connects networks across large geographical areas.
- A home or office network is a common LAN example.
- A city-wide campus network can be an example of MAN.
- The Internet is a common example of WAN.
- Network speed depends on the technology and infrastructure, not only the network type.
- LAN, MAN and WAN are important concepts for understanding network infrastructure.
- Networking knowledge helps DevOps engineers understand communication between servers and cloud environments.

Understanding LAN, MAN and WAN helps us identify how networks are organized based on their geographical coverage.
