---
layout: post
title: "VLAN Fundamentals"
date: 2026-12-23 10:15:00 +0000
categories: [DevOps, Computer Networking]
tags: [networking, vlan, network-segmentation, vlan-tagging, inter-vlan-routing]
mermaid: true
---

## 1. What is a VLAN?

**VLAN (Virtual Local Area Network)** is a networking technology that divides a physical network into multiple logical networks.

It allows network administrators to separate devices into different network groups without requiring separate physical switches for every group.

Each VLAN acts as a separate Layer 2 broadcast domain.

For example, an organization may have different departments:

- Administration
- Development
- Finance
- Guest Network

Instead of placing every device in one network, administrators can assign devices to separate VLANs.

### Example

```mermaid
flowchart TD
    A["Physical Network Switch"] --> B["VLAN 10 - Administration"]
    A --> C["VLAN 20 - Development"]
    A --> D["VLAN 30 - Finance"]
    A --> E["VLAN 40 - Guest"]
```

Even though all devices may connect to the same physical switch, VLANs keep their Layer 2 traffic logically separated.

## 2. Why Are VLANs Needed?

VLANs help organizations organize and manage their networks more effectively.

### 1. Network Segmentation

VLANs divide a large network into smaller logical networks.

For example, development and finance devices can be placed in separate VLANs.

### 2. Improved Security

VLANs help isolate groups of devices from each other.

Communication between VLANs requires Layer 3 routing, where firewall rules or access control policies can restrict unwanted traffic.

**Note:** VLAN separation alone is not a complete security solution. Additional access controls are required.

### 3. Reduced Broadcast Traffic

Each VLAN forms a separate broadcast domain.

A broadcast sent within one VLAN normally does not reach devices in another VLAN through a properly configured switch.

### 4. Easier Network Management

Administrators can organize devices based on departments, functions, or security requirements.

### 5. Flexible Network Design

Devices belonging to the same VLAN can be connected through different compatible switches without needing to be physically located in the same room.

## 3. How VLANs Work

A managed network switch supports VLAN configuration.

Administrators assign switch ports to specific VLANs.

When a device sends traffic through an access port, the switch associates that traffic with the port's configured VLAN.

The switch forwards Layer 2 traffic within the same VLAN.

### Example

An organization uses one managed switch with three VLANs:

| VLAN ID | Department | Network |
|---|---|---|
| 10 | Administration | 192.168.10.0/24 |
| 20 | Development | 192.168.20.0/24 |
| 30 | Finance | 192.168.30.0/24 |

```mermaid
flowchart TD
    S["Managed Switch"]
    S --> A["VLAN 10<br/>Administration"]
    S --> B["VLAN 20<br/>Development"]
    S --> C["VLAN 30<br/>Finance"]
    A --> A1["Admin PCs"]
    B --> B1["Developer PCs"]
    C --> C1["Finance PCs"]
```

Devices in different VLANs cannot communicate directly at Layer 2.

They need a Layer 3 device, such as a router or Layer 3 switch, to communicate between VLANs.

## 4. VLAN ID and VLAN Membership

Every VLAN is identified using a **VLAN ID**.

A VLAN ID helps switches identify which logical network a frame belongs to.

For example:

| VLAN ID | Name | Purpose |
|---|---|---|
| 10 | ADMIN | Administration devices |
| 20 | DEV | Development devices |
| 30 | FINANCE | Finance devices |
| 40 | GUEST | Guest devices |

The IEEE 802.1Q VLAN tag uses a 12-bit VLAN identifier field.

This provides 4096 possible values, from 0 to 4095. VLAN IDs 0 and 4095 are reserved, so the normal usable VLAN ID range is 1–4094.

### VLAN Membership

VLAN membership determines which VLAN a switch port or device belongs to.

For example:

- Port 1 → VLAN 10
- Port 2 → VLAN 10
- Port 3 → VLAN 20
- Port 4 → VLAN 30

Devices connected to ports 1 and 2 belong to the same VLAN.

## 5. Access Ports vs Trunk Ports

Switch ports are commonly configured as access ports or trunk ports.

### 5.1 Access Port

An **Access Port** normally carries traffic for one VLAN.

It is commonly used to connect end devices such as:

- Desktop computers
- Laptops
- Printers
- Servers

Example:

```text
Computer
   |
   | Untagged Ethernet Frames
   |
Switch Port 1
   |
   v
VLAN 10
```

The switch associates incoming untagged traffic with the access VLAN configured on that port.

### 5.2 Trunk Port

A **Trunk Port** carries traffic for multiple VLANs over one physical connection.

It is commonly used between:

- Two network switches
- A switch and a router
- A switch and a VLAN-aware server

Example:

```text
Switch A
   |
   | VLAN 10, 20, 30
   | Tagged Traffic
   |
Trunk Link
   |
   v
Switch B
```

The trunk link carries frames belonging to multiple VLANs.

### Comparison

| Feature | Access Port | Trunk Port |
|---|---|---|
| VLANs | Normally one VLAN | Multiple VLANs |
| Common Connection | End devices | Network devices |
| Frame Handling | Usually untagged on the access link | Usually tagged |
| Purpose | Connect devices to a VLAN | Carry multiple VLANs |

**Note:** Trunk ports can have a native VLAN. Traffic belonging to that VLAN may be transmitted untagged, depending on the switch configuration.

## 6. VLAN Tagging – IEEE 802.1Q

**IEEE 802.1Q** is a standard used to identify VLAN membership in Ethernet frames.

When a frame travels across a VLAN trunk, the switch can insert a VLAN tag into the Ethernet frame.

This tag identifies which VLAN the frame belongs to.

The receiving switch reads the VLAN tag and forwards the frame within the appropriate VLAN.

### VLAN Tagging Process

```mermaid
flowchart TD
    A["Device Sends Ethernet Frame"] --> B["Switch Receives Frame"]
    B --> C["Assign VLAN Membership"]
    C --> D["Add 802.1Q Tag"]
    D --> E["Send Through Trunk Link"]
    E --> F["Receiving Switch Reads VLAN Tag"]
    F --> G["Forward Within Correct VLAN"]
```

### Example

Suppose a frame belongs to VLAN 20.

The switch adds the VLAN ID to the frame before sending it through a trunk link.

```text
Ethernet Frame

+----------------+----------------+
| Ethernet Header| Payload        |
+----------------+----------------+

802.1Q Tagged Frame

+----------------+----------+----------------+
| Ethernet Header| VLAN Tag | Payload        |
+----------------+----------+----------------+
```

The 802.1Q tag is 4 bytes long and includes the VLAN identifier.

**Important:** Access-port traffic is normally untagged on the device-facing link. VLAN tags are commonly used on trunk links.

## 7. Inter-VLAN Routing

By default, devices in different VLANs cannot communicate directly at Layer 2.

**Inter-VLAN Routing** allows devices in different VLANs to communicate through a Layer 3 device.

This can be implemented using:

- A router with VLAN interfaces.
- A Layer 3 switch with VLAN interfaces.
- A virtual routing device in supported network environments.

### Example

Consider:

```text
VLAN 10: 192.168.10.0/24
VLAN 20: 192.168.20.0/24
```

A device in VLAN 10 wants to communicate with a server in VLAN 20.

The traffic is sent to the default gateway of VLAN 10. A Layer 3 device routes it toward VLAN 20.

```mermaid
flowchart TD
    A["Computer A<br/>VLAN 10"] --> B["Layer 3 Switch"]
    C["Inter-VLAN Routing"] --- B
    B --> D["VLAN 20"]
    D --> E["Server B"]
```

### Router-on-a-Stick

Router-on-a-Stick is one method of implementing inter-VLAN routing.

A router uses one physical interface configured with multiple logical subinterfaces.

Each subinterface handles a different VLAN.

```text
VLAN 10 ----\
             \
              Switch ===== Trunk ===== Router
             /                         Subinterface 10
VLAN 20 ----/                          Subinterface 20
```

The trunk link carries traffic for multiple VLANs between the switch and router.

## 8. VLAN vs Subnet

VLANs and IP subnets are related, but they are not the same.

A VLAN separates traffic at Layer 2, while an IP subnet organizes IP addresses at Layer 3.

| Feature | VLAN | Subnet |
|---|---|---|
| Network Layer | Layer 2 | Layer 3 |
| Main Purpose | Logical network segmentation | IP address organization |
| Identifier | VLAN ID | Network prefix |
| Example | VLAN 10 | 192.168.10.0/24 |
| Communication | Layer 2 switching | Layer 3 routing between subnets |

### How They Work Together

In many enterprise networks, one VLAN is associated with one IP subnet.

For example:

```text
VLAN 10
192.168.10.0/24

VLAN 20
192.168.20.0/24
```

This makes network administration easier.

However, VLANs and subnets are separate concepts. Their relationship depends on the network design.

## 9. VLAN Configuration Basics

VLAN configuration depends on the switch manufacturer and operating system.

The following is an illustrative Cisco IOS-style configuration.

### Create VLANs

```bash
configure terminal

vlan 10
 name ADMIN

vlan 20
 name DEVELOPMENT

vlan 30
 name FINANCE

end
```

This creates three VLANs.

### Configure an Access Port

```bash
configure terminal

interface gigabitEthernet 0/1
 switchport mode access
 switchport access vlan 10

end
```

This assigns the port to VLAN 10.

### Configure a Trunk Port

```bash
configure terminal

interface gigabitEthernet 0/24
 switchport mode trunk
 switchport trunk allowed vlan 10,20,30

end
```

This configures the interface as a trunk and allows the specified VLANs.

### Verify VLAN Configuration

```bash
show vlan brief
```

This displays VLANs and their assigned access ports.

To inspect trunk interfaces:

```bash
show interfaces trunk
```

**Note:** These commands are examples for Cisco IOS-style switches. Syntax varies across vendors and platforms. Some switches also require additional trunk or encapsulation settings.

## 10. VLANs in Enterprise and Cloud Networks

VLANs are widely used in enterprise networks to separate departments and infrastructure.

### Enterprise Networks

Organizations can use VLANs to separate:

- Employee devices
- Development systems
- Production servers
- Guest Wi-Fi
- Network management devices

### Data Centers

VLANs help separate server groups and network traffic within data center switching environments.

### Cloud Networks

Cloud networking services provide logical network segmentation, but they do not always expose traditional VLAN configuration to customers.

For example, AWS uses:

- **VPC:** A logically isolated virtual network.
- **Subnets:** IP address ranges inside a VPC.
- **Security Groups:** Virtual firewall rules for network traffic.
- **Network ACLs:** Rules that control traffic at the subnet level.

These services provide network isolation and access control through cloud networking features rather than requiring customers to configure physical switch VLANs directly.

## 11. Common VLAN Problems

Some common VLAN-related issues include:

| Problem | Possible Reason |
|---|---|
| Device cannot communicate within its VLAN | Incorrect VLAN assignment or physical connectivity issue |
| VLAN traffic not passing through trunk | VLAN not allowed on the trunk |
| Devices in different VLANs cannot communicate | Inter-VLAN routing is missing or misconfigured |
| Incorrect VLAN assignment | Access port configured with the wrong VLAN |
| Trunk communication failure | Mismatched trunk or native VLAN configuration |
| Unexpected network access | Incorrect VLAN or security policy configuration |

### Troubleshooting Checklist

When troubleshooting VLAN connectivity:

1. Verify the VLAN exists on the switch.
2. Check the access port's VLAN assignment.
3. Verify trunk links and allowed VLANs.
4. Check native VLAN settings where applicable.
5. Verify the device's IP address and subnet configuration.
6. Check the default gateway and inter-VLAN routing.
7. Review firewall and access control rules.

## 12. Key Takeaways

- VLANs divide a physical network into separate logical networks.
- Each VLAN creates a separate Layer 2 broadcast domain.
- VLAN IDs identify individual VLANs.
- Access ports normally carry traffic for one VLAN.
- Trunk ports carry traffic for multiple VLANs.
- IEEE 802.1Q provides VLAN tagging on Ethernet links.
- Inter-VLAN routing enables communication between different VLANs.
- VLANs and IP subnets are different but commonly used together.
- VLANs help improve network organization, segmentation, and access control.
