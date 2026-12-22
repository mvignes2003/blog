---
layout: post
title: "TCP/IP Model"
date: 2026-12-22 10:05:00 +0000
categories: [DevOps, Computer Networking]
tags: [networking, tcp-ip, tcp-ip-model, network-architecture]
mermaid: true
---

When you access a website, send an email, or connect to a remote server, different networking protocols work together to transfer data.

But how do these protocols work together?

The **TCP/IP Model** provides a structure for understanding how communication happens between devices over a network.

TCP/IP stands for **Transmission Control Protocol / Internet Protocol**.

It is the foundation of communication used by the Internet and most modern computer networks.

In this article, we will understand its four layers and how they work together to deliver data between devices.

## 1. What is the TCP/IP Model?

The **TCP/IP Model** is a networking framework that explains how devices communicate using a collection of network protocols.

It organizes network communication into four layers.

Each layer performs a specific responsibility and works with the other layers to deliver data.

The four layers are:

1. Application Layer
2. Transport Layer
3. Internet Layer
4. Network Access Layer

```mermaid
flowchart TB
    A["Application Layer"]
    B["Transport Layer"]
    C["Internet Layer"]
    D["Network Access Layer"]

    A --> B --> C --> D
```

The TCP/IP Model is based on the protocols used by the Internet.

It helps us understand how application communication, data transport, IP addressing and local network delivery work together.

## 2. Understanding the Four Layers

Each layer has a different responsibility in network communication.

### Layer 4 – Application Layer

The **Application Layer** provides network communication services to applications.

It defines how applications exchange information over a network.

**Common Protocols:**

| Protocol | Purpose |
|---|---|
| HTTP | Communication between web clients and servers |
| HTTPS | Secure web communication |
| DNS | Resolves domain names into IP addresses |
| SSH | Secure remote access |
| SMTP | Sending emails |
| DHCP | Automatic network configuration |

**Example:**

When you open a website, your browser uses HTTP or HTTPS to request information from the web server.

The Application Layer defines the format and rules used for this communication.

### Layer 3 – Transport Layer

The **Transport Layer** provides communication between applications running on different devices.

It uses port numbers to identify the application endpoints involved in communication.

The two main transport protocols are:

- **TCP:** Provides reliable and ordered data delivery.
- **UDP:** Provides connectionless data transport.

Applications use these protocols depending on their communication requirements.

**Example:**

When a browser communicates with a web server, the Transport Layer carries the application data using the appropriate transport protocol.

**Important Terms:**

- TCP uses segments.
- UDP uses datagrams.
- Port numbers identify application communication endpoints.

We will explore the differences between TCP and UDP in a separate article.

### Layer 2 – Internet Layer

The **Internet Layer** handles communication between different networks.

It uses IP addresses to identify source and destination interfaces.

**Main Responsibilities:**

- Provides logical addressing using IP addresses.
- Helps route packets between networks.
- Supports packet forwarding.
- Moves packets towards their destination.

**Important Protocols:**

| Protocol | Purpose |
|---|---|
| IPv4 | 32-bit IP addressing |
| IPv6 | 128-bit IP addressing |
| ICMP | Network error reporting and diagnostics |

**Example:**

Imagine your computer needs to communicate with a web server outside your local network.

Your computer creates an IP packet containing source and destination IP addresses.

Routers examine the destination IP address and use routing information to forward the packet towards the destination network.

The main data unit at this layer is called an **IP Packet**.

### Layer 1 – Network Access Layer

The **Network Access Layer** handles communication over the local network link.

It prepares IP packets for transmission using the connected network technology.

**Main Responsibilities:**

- Organizes data into frames.
- Handles local network delivery.
- Uses MAC addresses for link-level addressing where applicable.
- Supports Ethernet and Wi-Fi communication.
- Transfers data through the physical network medium.

**Common Technologies:**

- Ethernet
- Wi-Fi
- MAC addressing
- Network Interface Cards (NICs)

**Example:**

When your computer sends data through an Ethernet cable or Wi-Fi connection, the Network Access Layer prepares the frame for transmission over that network link.

The main data unit is called a **Frame**.

**Note:** The TCP/IP Model does not define a separate Physical Layer. Physical transmission is included within the Network Access or Link Layer.

## 3. How Do the Four Layers Work Together?

Understanding individual layers is useful, but the important part is how they work together.

Let's take an example of a computer communicating with a web server.

```mermaid
flowchart TD
    A["Browser creates a request"]
    B["Application Layer<br/>HTTP request"]
    C["Transport Layer<br/>TCP or UDP transport"]
    D["Internet Layer<br/>IP packet"]
    E["Network Access Layer<br/>Network frame"]
    F["Data travels through the network"]
    G["Destination server receives the data"]

    A --> B --> C --> D --> E --> F --> G
```

The process works as follows:

1. The browser creates an application request.
2. The Transport Layer carries the request using TCP or UDP.
3. The Internet Layer prepares an IP packet with source and destination IP addresses.
4. The Network Access Layer places the packet inside a network frame.
5. The frame is transmitted through the local network.
6. Routers forward the IP packet towards the destination network.
7. The destination device processes the received information and delivers it to the appropriate application.

The receiving device processes the information in the reverse direction.

**Important:** When data travels across multiple networks, the Network Access frame can change at each network link. The IP packet is forwarded towards its destination.

## 4. What is Encapsulation and Decapsulation?

Two important processes in TCP/IP communication are **Encapsulation** and **Decapsulation**.

### Encapsulation

Encapsulation happens on the sender side.

As data moves down the TCP/IP layers, each layer adds control information required for communication.

Let's understand this using a simple example.

```mermaid
flowchart TD
    A["Application Data"]
    B["Transport Header + Data<br/>TCP Segment or UDP Datagram"]
    C["IP Header + Transport Data<br/>IP Packet"]
    D["Frame Header + IP Packet + Trailer<br/>Network Frame"]
    E["Physical Transmission<br/>Signals"]

    A --> B --> C --> D --> E
```

Each layer adds different information:

- **Transport Layer:** Adds TCP or UDP header information, including port numbers.
- **Internet Layer:** Adds source and destination IP addresses.
- **Network Access Layer:** Adds frame information required for local link delivery.

### Decapsulation

Decapsulation happens on the receiving side.

As data moves up the layers, each layer processes the control information added by the corresponding layer.

The receiving application finally gets the original application data.

**Remember:**

- Encapsulation happens at the sender.
- Decapsulation happens at the receiver.

## 5. OSI Model vs TCP/IP Model

Both models help us understand network communication, but they organize networking functions differently.

The OSI Model contains seven layers, while the TCP/IP Model is commonly represented using four layers.

Here is their conceptual mapping:

| OSI Model | TCP/IP Model |
|---|---|
| Application | Application |
| Presentation | Application |
| Session | Application |
| Transport | Transport |
| Network | Internet |
| Data Link | Network Access |
| Physical | Network Access |

**Main Differences:**

| OSI Model | TCP/IP Model |
|---|---|
| Contains seven layers | Commonly contains four layers |
| Mainly a conceptual reference model | Based on Internet protocol architecture |
| Separates Application, Presentation and Session | Combines these functions into Application |
| Separates Data Link and Physical | Combines them into Network Access |

**Important:** This mapping is a way to compare the models. Real-world protocols do not always fit perfectly into individual layers.

## 6. Real-World Example – Opening a Website

Let's understand how TCP/IP works when you visit a website.

Imagine you open a browser and visit:

```text
https://example.com
```

The following communication takes place:

**Step 1 – Application Layer**

The browser creates an HTTPS request to access the website.

DNS resolution may also be required to find the server's IP address.

**Step 2 – Transport Layer**

The request is carried using a transport protocol.

For example:

- HTTP/1.1 and HTTP/2 commonly use TCP.
- HTTP/3 uses QUIC over UDP.

**Step 3 – Internet Layer**

IP addressing identifies the source and destination interfaces.

Routers use routing information to forward packets towards the web server.

**Step 4 – Network Access Layer**

The IP packet is placed inside a frame and transmitted through Ethernet or Wi-Fi.

**Complete Communication Flow:**

```mermaid
flowchart TD
    A["User opens example.com"]
    B["Browser creates HTTPS request"]
    C["Transport protocol carries the data"]
    D["IP packet is created"]
    E["Local network frame is created"]
    F["Routers forward the packet"]
    G["Web server receives the request"]
    H["Server sends a response"]

    A --> B --> C --> D --> E --> F --> G --> H
```

The web server processes the request and sends a response back to the browser.

This entire process happens within a very short time.

## 7. TCP/IP in DevOps

Understanding TCP/IP is important when working with applications, servers and cloud environments.

**1. Application Deployment**

Deployed applications use network protocols to communicate with users and other services.

**2. Server Communication**

Servers use IP addresses and transport protocols to communicate with databases, application services and remote systems.

**3. Container Networking**

Containers communicate through network interfaces, IP addresses and ports. TCP/IP knowledge helps when investigating container connectivity.

**4. Cloud Networking**

Cloud platforms such as AWS use IP addressing, routing and network communication to connect cloud resources.

**5. Service Communication**

In a distributed application, different services communicate over a network. Understanding TCP/IP helps identify how data moves between these services.

## 8. Key Takeaways

- TCP/IP is the foundation of modern Internet communication.
- The TCP/IP Model is commonly represented using four layers.
- The Application Layer supports application-level communication.
- The Transport Layer carries data between application endpoints.
- The Internet Layer handles IP addressing and packet routing.
- The Network Access Layer handles communication over the local network link.
- Encapsulation adds control information before transmission.
- Decapsulation processes that information at the receiving device.
- The four layers work together to deliver data between applications.

Understanding the TCP/IP Model helps us understand how Internet communication works and provides a foundation for learning advanced networking concepts.
