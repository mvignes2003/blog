---
layout: post
title: "Network Topologies"
date: 2026-12-21 10:10:00 +0000
categories: [DevOps, Computer Networking]
tags: [networking, topologies]
mermaid: true
---

In a computer network, devices are connected to each other to communicate and share information.

But devices can be connected in different ways.

For example:

- Multiple computers connected to one central switch.
- Computers connected in a circular arrangement.
- Devices connected to multiple other devices.

These different connection arrangements are called **Network Topologies**.

Let's understand the different types of network topologies.

## 1. What Is Network Topology?

**Network Topology** describes how devices and connections are arranged in a computer network.

It explains how computers, switches, routers and other network devices are connected.

The arrangement of a network is called its topology.

For example:

Imagine an office with ten computers.

All ten computers are connected to one central switch.

This arrangement is called a Star Topology.

Network topology helps us understand:

- How devices are connected.
- How data travels through a network.
- Where network failures can happen.
- How a network can be expanded.

## 2. Types of Network Topology

Network topologies are commonly classified into different types.

The important types are:

1. Bus Topology
2. Star Topology
3. Ring Topology
4. Mesh Topology
5. Tree Topology
6. Hybrid Topology

Each topology has a different structure.

## 3. Bus Topology

**Bus Topology** is a network arrangement where all devices are connected to a single main communication cable.

This main cable is called the **Backbone Cable**.

All connected devices share this communication medium.

### Bus Topology Diagram

```mermaid
flowchart LR
    A["Computer 1"] --- B["Main Cable"]
    C["Computer 2"] --- B
    D["Computer 3"] --- B
    E["Computer 4"] --- B
```

### How It Works

1. All devices connect to the same main cable.
2. A device sends data through the cable.
3. The signal travels along the shared cable.
4. Connected devices receive the signal and check whether the data is intended for them.

Traditional bus networks use terminators at both ends of the main cable to prevent signal reflection.

### Advantages

- Simple network structure.
- Uses less cable than some other topologies.
- Can be inexpensive for small networks.

### Disadvantages

- Failure of the main cable can affect the entire network.
- Performance can decrease when many devices communicate.
- Troubleshooting can be difficult.
- Adding more devices can affect network performance.

### Where Is It Used?

Bus topology was commonly used in older Ethernet networks.

It is rarely used in modern office networks.

## 4. Star Topology

**Star Topology** is a network arrangement where all devices connect to one central network device.

The central device is usually a network switch.

### Star Topology Diagram

```mermaid
flowchart TD
    S["Central Switch"]
    S --- A["Computer 1"]
    S --- B["Computer 2"]
    S --- C["Computer 3"]
    S --- D["Computer 4"]
    S --- E["Printer"]
```

### How It Works

1. All devices connect to the central switch.
2. A device sends data to the switch.
3. The switch forwards the data to the appropriate destination.
4. The receiving device gets the data.

### Advantages

- Easy to install and manage.
- Easy to add or remove devices.
- Failure of one device's cable usually does not affect other devices.
- Easy to troubleshoot individual connections.

### Disadvantages

- Failure of the central switch can affect all connected devices.
- Requires more cables than a traditional bus topology.
- Network expansion may require a larger switch or additional switches.

### Where Is It Used?

Star topology is widely used in:

- Home networks.
- Office networks.
- College computer laboratories.
- Modern Ethernet LANs.

It is one of the most common network arrangements.

## 5. Ring Topology

**Ring Topology** is a network arrangement where each device connects to two neighboring devices, forming a closed loop.

Data travels around the ring according to the network's communication method.

### Ring Topology Diagram

```mermaid
flowchart LR
    A["Computer 1"] --- B["Computer 2"]
    B --- C["Computer 3"]
    C --- D["Computer 4"]
    D --- A
```

### How It Works

1. Devices are connected in a circular arrangement.
2. A device sends data to the next device.
3. Data travels around the ring.
4. The destination device receives the data.

Some ring networks use **Token Passing** to control which device can transmit data.

A token is a special control message that gives a device permission to send data.

### Advantages

- Provides an organized communication structure.
- Token-based systems can avoid data collisions.
- Every device gets an opportunity to transmit in token-based networks.

### Disadvantages

- A single link or device failure can interrupt a simple single ring.
- Adding or removing devices may affect communication.
- Troubleshooting can be difficult.

Some ring networks use a second ring or protection mechanisms to improve reliability.

### Where Is It Used?

Ring topology has been used in:

- Token Ring networks.
- Some fibre-optic communication systems.
- Certain industrial networks.

It is less common in ordinary modern office LANs.

## 6. Mesh Topology

**Mesh Topology** is a network arrangement where devices have multiple connections to other devices.

This provides alternative paths for data communication.

There are two main types:

- Full Mesh
- Partial Mesh

### Full Mesh Topology

In a full mesh network, every device has a direct connection to every other device.

```mermaid
flowchart TD
    A["Device A"] --- B["Device B"]
    A --- C["Device C"]
    A --- D["Device D"]
    B --- C
    B --- D
    C --- D
```

### Partial Mesh Topology

In a partial mesh network, only selected devices have multiple connections.

```mermaid
flowchart TD
    A["Device A"] --- B["Device B"]
    A --- C["Device C"]
    B --- C
    B --- D["Device D"]
    C --- E["Device E"]
```

### How It Works

1. Devices communicate through available network paths.
2. If one path fails, another path may be available.
3. Routing or failover mechanisms can select an alternative path when properly configured.

### Advantages

- Provides multiple communication paths.
- Can improve network reliability.
- Supports alternative routes when a connection fails.
- Useful for critical network infrastructure.

### Disadvantages

- Requires more network connections.
- Can be expensive to implement.
- Configuration and management can be complex.

### Where Is It Used?

Mesh topology is used in:

- Wireless mesh networks.
- Data center networks.
- Large enterprise networks.
- Critical communication infrastructure.

## 7. Tree Topology

**Tree Topology** is a hierarchical network arrangement where multiple network devices are connected in a structure similar to a tree.

It combines features of star topology and hierarchical network design.

### Tree Topology Diagram

```mermaid
flowchart TD
    A["Core Switch"] --> B["Distribution Switch 1"]
    A --> C["Distribution Switch 2"]
    B --> D["Computer 1"]
    B --> E["Computer 2"]
    C --> F["Computer 3"]
    C --> G["Computer 4"]
```

### How It Works

1. A central device connects to other network devices.
2. Each lower-level device connects to additional devices.
3. Data travels through the hierarchical network.
4. Different branches can serve different departments or locations.

### Advantages

- Easy to expand by adding branches.
- Suitable for large networks.
- Supports hierarchical network management.
- Helps organize devices into different sections.

### Disadvantages

- Failure of an important upper-level device can affect multiple branches.
- Requires careful network planning.
- Can become complex as the network grows.

### Where Is It Used?

Tree topology is commonly seen in:

- Large office networks.
- College networks.
- Enterprise network infrastructure.
- Multi-floor building networks.

## 8. Hybrid Topology

**Hybrid Topology** combines two or more different network topologies in a single network.

For example, an organization may use star topology in individual departments and connect those departments through a larger hierarchical network.

### Hybrid Topology Diagram

```mermaid
flowchart TD
    A["Core Switch"] --> B["Department Switch 1"]
    A --> C["Department Switch 2"]
    B --> D["Computer 1"]
    B --> E["Computer 2"]
    C --> F["Computer 3"]
    C --> G["Computer 4"]
```

### How It Works

1. Different sections of a network use different arrangements.
2. Network devices connect these sections.
3. The complete network works as one larger infrastructure.

### Advantages

- Flexible network design.
- Supports large organizations.
- Can be expanded based on requirements.
- Allows different network structures to work together.

### Disadvantages

- Can be expensive to implement.
- Requires proper planning.
- Troubleshooting and management can be complex.

### Where Is It Used?

Hybrid topology is commonly found in:

- Large organizations.
- Universities.
- Enterprise networks.
- Data center environments.

## 9. Comparison of Network Topologies

Let's compare the different network topologies.

| Topology | Structure | Main Advantage | Main Disadvantage |
|---|---|---|---|
| Bus | Single main cable | Simple structure | Main cable failure affects network |
| Star | Central device | Easy management | Central device is a failure point |
| Ring | Circular connection | Organized communication | Link failure can interrupt a simple ring |
| Mesh | Multiple connections | Alternative paths | Expensive and complex |
| Tree | Hierarchical structure | Easy expansion | Upper-level failure can affect branches |
| Hybrid | Combination of topologies | Flexible design | Complex management |

## 10. Physical vs Logical Topology

Network topology can also be understood in two different ways.

### Physical Topology

Physical topology describes how devices and network connections are physically arranged.

For example:

- Where switches are installed.
- How computers are connected using Ethernet cables.
- How network devices are arranged in a building.

### Logical Topology

Logical topology describes how data flows between devices through a network.

It focuses on communication rather than the physical cable arrangement.

### Difference

| Physical Topology | Logical Topology |
|---|---|
| Describes physical connections | Describes data communication |
| Focuses on cables and devices | Focuses on data flow |
| Shows physical arrangement | Shows communication behavior |

A network's physical and logical topologies do not always have to be the same.

For example, devices may be physically connected through switches, but VLANs can organize their logical network communication into separate groups.

## 11. Network Topologies in DevOps

Understanding network topology is useful for DevOps engineers because applications and servers depend on network communication.

### 1. Server Communication

Servers connect through switches, routers and other network devices.

Understanding network arrangements helps troubleshoot communication problems.

### 2. Data Center Networking

Data centers use structured network designs to connect servers, storage systems and network devices.

### 3. Cloud Networking

Cloud environments use virtual networks, subnets, routing and other networking components.

### 4. High Availability

Network designs with alternative communication paths can help reduce the impact of connection failures.

For example, redundant network connections can help maintain communication if one link fails.

### 5. Troubleshooting

Understanding the network structure helps identify whether a problem is related to a device, cable, switch or network path.

## Key Takeaways

- Network topology describes how devices are connected in a network.
- Bus topology connects devices through a shared main cable.
- Star topology connects devices through a central network device.
- Ring topology connects devices in a circular arrangement.
- Mesh topology provides multiple communication paths.
- Tree topology uses a hierarchical network structure.
- Hybrid topology combines different network arrangements.
- Physical topology describes device connections.
- Logical topology describes how data travels through a network.
- Understanding network topology helps with network design and troubleshooting.

Network topology is an important networking concept because it helps us understand how devices are organized and how communication happens inside a network.
