---
layout: post
title: "What is Computer Networking?"
date: 2026-12-21 10:00:00 +0000
categories: [DevOps, Computer Networking]
tags: [networking, fundamentals]
mermaid: true
---

Computers are often connected to each other to communicate and share information.

For example:

- A computer accesses a website.
- A laptop connects to a printer.
- A mobile phone connects to Wi-Fi.
- A server communicates with another server.
- A developer connects to a remote Linux server.

All these activities use computer networking.

Let's understand the basics.

## 1. What Is Computer Networking?

**Computer Networking** is the process of connecting two or more devices so they can communicate and share information.

These devices can include:

- Computers
- Laptops
- Mobile phones
- Servers
- Printers
- Routers
- Network storage devices

A network allows connected devices to exchange data and access shared resources.

### Simple Example

Imagine you have two computers connected to the same network.

Computer A wants to send a file to Computer B.

Instead of using a pen drive, both computers can communicate through the network and share the file.

This is an example of computer networking.

## 2. Why Do We Need Computer Networking?

Networking is important because it allows devices to communicate and share resources.

Some common uses include:

**1. Communication**

Devices can exchange information with each other.

Example: Sending files between computers.

**2. Internet Access**

Networking allows computers and mobile phones to access websites and online services.

**3. Resource Sharing**

Multiple devices can use shared resources such as printers and storage.

**4. Server Communication**

Applications and servers communicate through networks to exchange information.

Example: A web application communicates with a database server.

**5. Remote Access**

Administrators can connect to remote servers and manage them.

Example: Connecting to an Ubuntu server using SSH.

## 3. How Does a Computer Network Work?

To understand networking, let's look at a simple example.

Imagine your laptop wants to send data to another computer.

The basic process is:

1. The sending device prepares the data.
2. The data is divided into smaller units called **packets** when required by the network protocols.
3. Network devices help forward the data towards its destination.
4. The receiving device gets the packets.
5. The receiving device processes the data.

A **network packet** is a small unit of data transmitted across a network.

### Basic Network Communication

```mermaid
flowchart LR
    A["Computer A"] -->|"Data"| B["Network Switch"]
    B -->|"Forward Data"| C["Computer B"]
```

A network switch connects devices within a local network and forwards data to the appropriate destination.

In real networks, routers, switches and other network devices may work together to deliver data between different networks.

## 4. What Are the Main Components of a Network?

A computer network uses different components to communicate.

Let's understand the important ones.

### 1. Network Interface Card (NIC)

A **Network Interface Card (NIC)** allows a device to connect to a network.

It can provide:

- Wired Ethernet connectivity.
- Wireless Wi-Fi connectivity.

A network interface normally has a **MAC address**, which is used to identify it at the local network level.

MAC stands for **Media Access Control**.

### 2. Switch

A switch connects multiple devices within a local network.

It forwards data to the appropriate device using MAC addresses.

Example:

Connecting multiple computers in an office.

### 3. Router

A router connects different networks and forwards data between them using IP addresses.

Example:

Connecting your home network to the internet.

### 4. Modem

A modem provides a connection to an Internet Service Provider (ISP) using the communication technology supported by that provider.

ISP stands for **Internet Service Provider**.

### 5. Access Point

A wireless access point allows Wi-Fi devices to connect to a network.

Example:

Connecting laptops and mobile phones to an office network through Wi-Fi.

### 6. Network Cables

Network cables connect devices through wired connections.

Example:

Ethernet cables are commonly used to connect computers, switches and routers.

We will understand these devices in detail in a later article.

## 5. What Is an IP Address?

An **IP Address** is a logical address assigned to a network interface so devices can communicate using the Internet Protocol.

IP stands for **Internet Protocol**.

Think of an IP address like a delivery address.

When data is sent to another device, the IP address helps identify the intended destination.

### Example of an IPv4 Address

```text
192.168.1.10
```

Another device may have:

```text
192.168.1.20
```

These addresses can identify devices within a local network.

### Check Your IP Address in Linux

Run:

```bash
ip addr
```

Or use:

```bash
ip -br addr
```

Example output:

```text
lo       UNKNOWN  127.0.0.1/8 ::1/128
enp0s3   UP       192.168.1.10/24
```

Here:

- `lo` is the loopback interface used for communication within the same device.
- `enp0s3` is a network interface.
- `192.168.1.10` is an IPv4 address.
- `/24` represents the network prefix length.

Your interface names and IP addresses may be different.

We will learn IPv4, IPv6, public IPs, private IPs and subnetting in the next module.

## 6. What Is a Network Protocol?

A **Network Protocol** is a set of rules that defines how devices communicate and exchange data.

Different protocols perform different tasks.

Some common networking protocols are:

| Protocol | Purpose |
|---|---|
| HTTP | Transfers web content |
| HTTPS | Secure web communication |
| TCP | Provides reliable, ordered data delivery |
| UDP | Sends data without establishing a connection |
| DNS | Resolves domain names into IP addresses |
| SSH | Provides secure remote server access |
| DHCP | Automatically provides network configuration |

For example:

When you open a website, your browser uses networking protocols to communicate with the website's server.

We will study these protocols in detail in the upcoming modules.

## 7. What Is a Client and Server?

In networking, devices and applications often communicate using a client-server model.

**Client:**

A client is a device or application that requests a service or resource.

Example:

Your web browser.

**Server:**

A server is a computer or application that provides services or resources to clients.

Example:

A web server that delivers website content.

### Client-Server Communication

```mermaid
sequenceDiagram
    participant C as Client (Browser)
    participant S as Web Server
    C->>S: Request Website
    S->>S: Process Request
    S-->>C: Send Website Response
    C->>C: Display Website
```

For example, when you open a website:

1. Your browser sends a request.
2. The web server receives the request.
3. The server processes it.
4. The server sends a response.
5. Your browser displays the website.

This is a common example of networking in real-world applications.

## 8. What Is a Network Port?

A **Port** is a logical communication endpoint used by applications and services on a device.

IP addresses help identify network interfaces, while port numbers help identify the application or service receiving network traffic.

Some common port numbers are:

| Port | Common Service |
|---|---|
| 22 | SSH |
| 53 | DNS |
| 80 | HTTP |
| 443 | HTTPS |
| 3306 | MySQL |
| 5432 | PostgreSQL |

### Example

Consider this address:

```text
192.168.1.10:80
```

Here:

- `192.168.1.10` is the IP address.
- `80` is the port number.

Together, they identify a network endpoint where a service can be accessed.

A service must also be running and listening on that port for connections to succeed.

We will learn ports and common services in detail in the DNS & Web Networking module.

## 9. Types of Computer Networks

Networks can be classified based on the geographical area they cover.

Some common types are:

- LAN – Local Area Network.
- MAN – Metropolitan Area Network.
- WAN – Wide Area Network.

For example:

- A home network is usually a LAN.
- A network connecting locations across a city may be a MAN.
- A network connecting locations across different countries may be a WAN.

We will understand these network types in the next article.

## 10. Where Is Networking Used in DevOps?

Networking is an important part of DevOps because applications, servers and cloud services need to communicate.

Some real-world examples:

**1. Application Deployment**

A web application communicates with users through a network and may communicate with backend services and databases.

**2. Cloud Computing**

Cloud servers communicate with databases, storage services and other applications.

**3. Container Communication**

Containers communicate with each other through container networks.

**4. Remote Server Management**

DevOps engineers use SSH to connect to remote Linux servers.

**5. CI/CD Pipelines**

Build servers communicate with source code repositories and deployment environments.

**6. Monitoring**

Monitoring tools collect metrics and other information from servers and applications over a network.

Without networking knowledge, it becomes difficult to understand how applications communicate and how deployed systems work.

## Key Takeaways

- Computer networking connects devices for communication and resource sharing.
- Networks allow computers, servers and other devices to exchange data.
- Data is transmitted through networks using packets.
- Switches connect devices within a local network.
- Routers connect different networks.
- NICs allow devices to connect to networks.
- IP addresses help identify network interfaces.
- Network protocols define communication rules.
- Clients request services, while servers provide them.
- Port numbers help identify services on a device.
- Networking is an essential foundation for DevOps and cloud computing.

Computer networking helps us understand how devices, applications and servers communicate with each other.
