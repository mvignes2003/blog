---
layout: post
title: "Static vs Dynamic IP"
date: 2026-12-21 11:10:00 +0000
categories: [DevOps, Computer Networking]
tags: [networking, ip, static-ip, dynamic-ip]
mermaid: true
---

Every device connected to a network needs an IP address to communicate with other devices.

But how does a device get its IP address?

There are two common ways:

1. Static IP Address
2. Dynamic IP Address

Let's understand how both work and where they are used.

## 1. What Is a Static IP Address?

A **Static IP Address** is an IP address that is manually configured or reserved so that a device keeps using the same address.

It does not normally change unless someone changes the configuration or the network setup changes.

### Example

Imagine an office has a server that hosts an application.

The server uses this IP address:

```text
192.168.1.100
```

The network administrator configures this address manually.

The server continues using the same IP address as long as its network configuration remains unchanged.

### Static IP Configuration Flow

```mermaid
flowchart TB
    A[Network Administrator]
    B[Configure Static IP]
    C[Server]
    D[Same IP Address]

    A --> B
    B --> C
    C --> D
```

### Where Are Static IP Addresses Used?

Static IP addresses are commonly used for:

- Servers.
- Network printers.
- Routers and network devices.
- Network monitoring systems.
- Devices that need a predictable address.

**Example:** A Linux server hosting an internal application may use a static IP address so that users can access it using a consistent network address.

## 2. What Is a Dynamic IP Address?

A **Dynamic IP Address** is an IP address assigned automatically to a device by a network service.

In most local networks, this is done using **DHCP (Dynamic Host Configuration Protocol)**.

The DHCP server provides network settings such as:

- IP address.
- Subnet mask or network prefix.
- Default gateway.
- DNS server addresses.

Dynamic IP addresses are usually assigned for a limited period called a **Lease Time**.

When the lease expires, the device may renew the same address or receive a different address.

### Example

Imagine you connect your laptop to your home Wi-Fi.

Your router has a DHCP server that automatically assigns an IP address.

For example:

```text
192.168.1.105
```

When another device connects, it may receive:

```text
192.168.1.106
```

The DHCP server manages these address assignments.

### Dynamic IP Assignment Flow

```mermaid
flowchart TB
    A[Device Connects to Network]
    B[Requests IP Address]
    C[DHCP Server]
    D[Assigns IP Address]
    E[Device Uses IP Address]

    A --> B
    B --> C
    C --> D
    D --> E
```

## 3. How Does DHCP Assign IP Addresses?

**DHCP (Dynamic Host Configuration Protocol)** automatically assigns IP addresses and other network settings to devices.

It commonly uses a four-step process known as **DORA**.

DORA stands for:

1. Discover
2. Offer
3. Request
4. Acknowledge

Let's understand each step.

### Step 1: Discover

The client device searches for an available DHCP server on the local network.

### Step 2: Offer

The DHCP server offers an available IP address to the client.

### Step 3: Request

The client requests the offered IP address.

### Step 4: Acknowledge

The DHCP server confirms the assignment and provides the network configuration.

### DHCP Working Diagram

```mermaid
sequenceDiagram
    participant C as Client
    participant D as DHCP Server

    C->>D: DHCP Discover
    D->>C: DHCP Offer
    C->>D: DHCP Request
    D->>C: DHCP Acknowledge
```

After this process, the client can use the assigned IP address to communicate on the network.

**Note:** DHCP commonly uses UDP ports 67 and 68 for IPv4 communication.

## 4. Static IP vs Dynamic IP

Both static and dynamic IP addresses allow devices to communicate over a network.

However, they differ in how addresses are assigned and managed.

| Feature | Static IP | Dynamic IP |
|---|---|---|
| Assignment | Manually configured or reserved | Automatically assigned |
| IP Address | Normally remains the same | May change |
| Configuration | Requires manual setup or reservation | Usually automatic through DHCP |
| Management | Requires configuration management | Managed by DHCP |
| Suitable For | Servers and network devices | Laptops, mobiles and everyday devices |
| Administration | More manual work | Easier for large numbers of devices |
| Address Changes | Only when configuration changes | Can change when the lease or network changes |

## 5. Advantages and Disadvantages

### Static IP Address

**Advantages:**

- Provides a predictable IP address.
- Useful for servers and network services.
- Makes remote access and network management easier.
- Helps maintain consistent connections to network devices.

**Disadvantages:**

- Requires proper configuration.
- Incorrect configuration can cause IP address conflicts.
- Managing many static addresses can become difficult.
- Network changes may require manual updates.

### Dynamic IP Address

**Advantages:**

- Automatically assigns IP addresses.
- Reduces manual configuration.
- Makes network management easier.
- Helps manage IP addresses for many devices.

**Disadvantages:**

- The IP address may change.
- Services that depend on a fixed address may need additional configuration.
- DHCP server problems can prevent devices from receiving network settings automatically.

## 6. Real-World Examples

Let's understand where static and dynamic IP addresses are used.

### Home Network

At home, multiple devices connect to the same Wi-Fi network.

For example:

- Mobile phone.
- Laptop.
- Smart TV.
- Tablet.

The router usually assigns IP addresses automatically using DHCP.

Example:

```text
Mobile Phone  → 192.168.1.101
Laptop        → 192.168.1.102
Smart TV      → 192.168.1.103
```

These are examples of dynamically assigned private IP addresses.

### Office Network

In an office, different devices may use different IP assignment methods.

For example:

- Employee laptops may use DHCP.
- Servers may use static IP addresses.
- Network printers may use DHCP reservations.
- Routers and switches may use manually configured management addresses.

This makes network administration easier.

## 7. DHCP Reservation vs Static IP

There is another important concept called **DHCP Reservation**.

A DHCP reservation allows the DHCP server to assign the same IP address to a particular device whenever it requests an address.

The reservation is usually associated with the device's MAC address or another client identifier.

### Example

Imagine an office printer needs to keep using:

```text
192.168.1.50
```

Instead of manually configuring the printer, the administrator creates a DHCP reservation in the router or DHCP server.

Whenever the printer requests an IP address, the DHCP server assigns the reserved address.

### DHCP Reservation Flow

```mermaid
flowchart TB
    A[Printer Connects]
    B[Requests IP Through DHCP]
    C[DHCP Server Checks Reservation]
    D[Assigns Reserved IP]
    E[Printer Uses Same IP]

    A --> B
    B --> C
    C --> D
    D --> E
```

**Important:** DHCP reservation is different from manually configuring a static IP on the device.

- Static IP: Configured directly on the device.
- DHCP reservation: Configured on the DHCP server.

Both can provide a predictable IP address.

## 8. Working with IP Addresses in Linux

Linux provides commands to inspect network interfaces and their IP addresses.

### Step 1: View Network Interfaces and IP Addresses

```bash
ip addr
```

This displays network interfaces and their assigned IP addresses.

### Step 2: View IP Addresses in Short Format

```bash
ip -br addr
```

Example output:

```text
lo       UNKNOWN  127.0.0.1/8
enp0s3   UP       192.168.1.105/24
```

Here:

- `lo` is the loopback interface.
- `enp0s3` is a network interface.
- `192.168.1.105/24` is an example IPv4 address and network prefix.

### Step 3: View the Default Gateway

```bash
ip route
```

Example output:

```text
default via 192.168.1.1 dev enp0s3
```

Here:

- `default` represents the default route.
- `192.168.1.1` is the default gateway.
- `enp0s3` is the network interface used for the route.

## 9. Configuring Static IP in Ubuntu Server

Ubuntu Server commonly uses **Netplan** to configure network settings.

Netplan uses YAML configuration files to define network interfaces and their settings.

Let's understand an example of static IP configuration.

### Step 1: Identify the Network Interface

Run:

```bash
ip -br addr
```

Example:

```text
lo       UNKNOWN  127.0.0.1/8
enp0s3   UP       192.168.1.105/24
```

Here, the network interface is `enp0s3`.

Your interface name may be different.

### Step 2: Find the Netplan Configuration File

Run:

```bash
ls /etc/netplan/
```

Example output:

```text
50-cloud-init.yaml
```

The filename can be different depending on the Ubuntu installation.

### Step 3: Edit the Configuration File

Open the appropriate YAML file:

```bash
sudo nano /etc/netplan/50-cloud-init.yaml
```

Example static IP configuration:

```yaml
network:
  version: 2
  ethernets:
    enp0s3:
      dhcp4: false
      addresses:
        - 192.168.1.100/24
      routes:
        - to: default
          via: 192.168.1.1
      nameservers:
        addresses:
          - 8.8.8.8
          - 1.1.1.1
```

**Important:**

- Replace `enp0s3` with your actual network interface.
- Replace the IP address and gateway with values suitable for your network.
- Make sure the selected IP address is available and does not conflict with another device.
- The DNS addresses above are examples.

### Step 4: Check the Configuration

Before applying the configuration, run:

```bash
sudo netplan generate
```

This checks whether the Netplan configuration can be generated.

### Step 5: Apply the Configuration

Run:

```bash
sudo netplan try
```

This temporarily applies the configuration and asks you to confirm it.

If the network works correctly, confirm the changes before the timeout.

You can also apply a configuration directly using:

```bash
sudo netplan apply
```

### Step 6: Verify the IP Address

Run:

```bash
ip -br addr
```

Check whether the expected static IP address is assigned.

**Safety Note:** Changing network settings on a remote server can disconnect your SSH session. Before changing a production or remotely accessed server, make sure you have console access or another recovery method. Also check the router's DHCP range to avoid address conflicts.

## 10. Configuring DHCP in Ubuntu Server

If you want Ubuntu Server to obtain an IP address automatically, you can enable DHCP through Netplan.

Open the relevant configuration file:

```bash
sudo nano /etc/netplan/50-cloud-init.yaml
```

Example configuration:

```yaml
network:
  version: 2
  ethernets:
    enp0s3:
      dhcp4: true
```

Here:

- `dhcp4: true` enables DHCP for IPv4.
- The DHCP server provides the IP address and other network settings.

Check the configuration:

```bash
sudo netplan generate
```

Apply it:

```bash
sudo netplan try
```

After confirming the configuration, verify the address:

```bash
ip -br addr
```

The device should receive an IPv4 address from the DHCP server if one is available.

**Note:** These are example configurations. Your interface name and existing Netplan setup may be different. Some installations use configuration files generated by cloud-init, so check the existing configuration before editing.

## 11. Where Are Static and Dynamic IPs Used in DevOps?

Understanding static and dynamic IP addresses is important in DevOps because servers, applications, and cloud resources need reliable network communication.

### Common DevOps Use Cases

**1. Linux Server Management**

Servers that need a predictable address may use static IP configuration or DHCP reservations.

**2. Application Deployment**

Applications may communicate with databases and other services using stable network addresses or DNS names.

**3. Cloud Infrastructure**

Cloud platforms such as AWS provide different IP addressing options for instances and network resources.

**4. Network Monitoring**

Monitoring systems need reliable ways to identify and communicate with servers and network devices.

**5. Remote Server Access**

SSH connections can use an IP address or DNS name to reach a remote server.

Example:

```bash
ssh username@192.168.1.100
```

Understanding these IP assignment methods helps when configuring servers and managing network connectivity.

## 12. Key Takeaways

- A static IP address is manually configured or reserved to remain predictable.
- A dynamic IP address is automatically assigned, commonly through DHCP.
- DHCP uses the DORA process: Discover, Offer, Request, and Acknowledge.
- DHCP lease time determines how long an assigned address can be used before renewal is needed.
- DHCP reservation provides a predictable address through the DHCP server.
- Ubuntu Server uses Netplan for network configuration.
- Static IP addresses are useful for servers and network devices.
- Dynamic IP addresses are commonly used for laptops, mobiles, and everyday devices.

Understanding static and dynamic IP addresses is important for managing servers and configuring networks.
