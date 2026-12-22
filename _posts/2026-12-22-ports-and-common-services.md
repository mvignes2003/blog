---
layout: post
title: "Ports and Common Services"
date: 2026-12-22 10:45:00 +0000
categories: [DevOps, Computer Networking]
tags: [networking, ports, tcp, udp, network-services]
mermaid: true
---

## 1. What is a Network Port?

A **network port** is a logical number used to identify a specific application or service communicating over a network.

A single server can run multiple services at the same time. Ports help the operating system deliver incoming network traffic to the correct service.

For example, a Linux server might run:

- Web application on port `80`
- Secure website on port `443`
- SSH service on port `22`
- Database service on port `3306`

Each service uses a port number to receive network traffic.

## 2. IP Address vs Port Number

An IP address identifies a network interface or destination on a network, while a port number identifies the application endpoint on that system.

Think of an IP address as a building address and a port number as a particular room inside that building.

| Feature | IP Address | Port Number |
|---|---|---|
| Purpose | Identifies a network destination | Identifies an application endpoint |
| Example | `192.168.1.10` | `80` |
| Used for | Network communication | Application communication |
| Version / Range | IPv4 or IPv6 | 0–65535 |

### Example

```text
192.168.1.10:80
       |      |
       |      └── Port Number
       |
       └── IP Address
```

Here, `192.168.1.10:80` represents a service endpoint on port 80 of that IP address.

## 3. How Ports Work in Client-Server Communication

When a client connects to a server, both sides use port numbers.

- The server listens on a particular port for incoming connections.
- The client normally uses a temporary source port.
- The destination port identifies the service the client wants to reach.

### Example: Opening a Website

When a browser connects to a website over HTTPS:

```text
Client Browser
      |
      | Source Port: Temporary Port
      |
      | Destination Port: 443
      v
Web Server
      |
      v
HTTPS Service
```

A connection is identified using information such as:

- Source IP address
- Source port
- Destination IP address
- Destination port
- Transport protocol (TCP or UDP)

These values together help distinguish different network connections.

## 4. TCP Ports vs UDP Ports

Port numbers can be used with both TCP and UDP.

Although the numerical ranges are the same, TCP and UDP maintain separate port spaces.

| Feature | TCP Port | UDP Port |
|---|---|---|
| Transport | TCP | UDP |
| Connection | Connection-oriented | Connectionless |
| Communication | Reliable, ordered byte stream | Individual datagrams |
| Example Services | HTTP/HTTPS, SSH | DNS, DHCP |

For example, TCP port `53` and UDP port `53` are separate endpoints.

A DNS server may use UDP port 53 for ordinary queries and TCP port 53 for other DNS operations.

## 5. Port Number Ranges

Port numbers range from `0` to `65535`.

They are divided into three main categories.

| Port Range | Category | Purpose |
|---|---|---|
| 0–1023 | Well-Known Ports | Common standard services |
| 1024–49151 | Registered Ports | Registered application services |
| 49152–65535 | Dynamic / Private Ports | Often used for temporary client connections |

### 5.1 Well-Known Ports

These ports are commonly assigned to standard network services.

Examples:

- `22` – SSH
- `25` – SMTP
- `53` – DNS
- `80` – HTTP
- `443` – HTTPS

### 5.2 Registered Ports

These ports are registered for specific applications and services.

Examples:

- `3306` – MySQL
- `5432` – PostgreSQL
- `6379` – Redis
- `8080` – Common alternative HTTP application port

### 5.3 Dynamic / Private Ports

These ports are commonly used as temporary source ports by client applications.

For example, when a browser connects to an HTTPS server, it may use a temporary source port while the server listens on destination port `443`.

The operating system usually selects the temporary port automatically.

**Note:** The actual temporary port range can vary depending on the operating system configuration.

## 6. Common Network Ports and Services

Below are some commonly used ports in networking and server administration.

| Port | Protocol | Service | Purpose |
|---:|---|---|---|
| 20 | TCP | FTP Data | Traditional FTP active-mode data |
| 21 | TCP | FTP | FTP control connection |
| 22 | TCP | SSH / SFTP | Secure remote access and file transfer |
| 25 | TCP | SMTP | Email transfer between mail servers |
| 53 | TCP / UDP | DNS | Domain name resolution |
| 67 | UDP | DHCP Server | Assigns network configuration |
| 68 | UDP | DHCP Client | Receives network configuration |
| 80 | TCP | HTTP | Web communication |
| 110 | TCP | POP3 | Email retrieval |
| 143 | TCP | IMAP | Email access |
| 443 | TCP | HTTPS | Secure web communication |
| 465 | TCP | SMTP over TLS | Secure email submission |
| 587 | TCP | SMTP Submission | Email submission |
| 993 | TCP | IMAPS | Secure email access |
| 995 | TCP | POP3S | Secure email retrieval |
| 3306 | TCP | MySQL | Database communication |
| 5432 | TCP | PostgreSQL | Database communication |
| 6379 | TCP | Redis | In-memory data store |
| 8080 | TCP | Alternative HTTP | Common application web port |
| 9090 | TCP | Commonly used by Prometheus | Monitoring service |

**Important:** These are common default ports, not mandatory port numbers. Applications can be configured to use different ports.

## 7. Listening Ports vs Open Ports

These two terms are related but have different meanings.

### Listening Port

A listening port is a port on which an application or service is waiting for incoming connections.

For example, an SSH server may listen on TCP port `22`.

### Open Port

An open port generally means that network traffic can reach a service through that port.

A service listening locally does not necessarily mean the port is accessible from another computer. Firewall rules, network configuration, and routing can affect accessibility.

### Example

```text
Application
    |
    v
Listening on TCP 443
    |
    v
Server Firewall
    |
    v
Network Access
    |
    v
Remote Client
```

If the firewall blocks port 443, the service may still be listening locally, but remote clients cannot connect through that firewall.

## 8. Checking Ports in Linux

Linux provides commands to inspect listening services and network connections.

### 8.1 Check Listening TCP Ports

Use the `ss` command:

```bash
sudo ss -tln
```

Options:

- `-t` – Display TCP sockets.
- `-l` – Show listening sockets.
- `-n` – Display numeric addresses and port numbers.

Example output:

```text
State   Recv-Q Send-Q Local Address:Port
LISTEN  0      128    0.0.0.0:22
LISTEN  0      4096   127.0.0.1:3306
LISTEN  0      511    0.0.0.0:80
```

This indicates that services are listening on ports 22, 3306, and 80.

### 8.2 Check Listening UDP Ports

```bash
sudo ss -uln
```

Options:

- `-u` – Display UDP sockets.
- `-l` – Show listening sockets.
- `-n` – Display numeric addresses and ports.

### 8.3 Check All Listening TCP and UDP Ports

```bash
sudo ss -tuln
```

This displays both TCP and UDP listening sockets.

### 8.4 Identify the Process Using a Port

To identify which process is using port 80:

```bash
sudo ss -tulnp | grep ':80'
```

Example output:

```text
LISTEN 0 511 0.0.0.0:80 0.0.0.0:* users:(("apache2",pid=1234,fd=4))
```

Here:

- `apache2` is the process name.
- `1234` is the process ID (PID).
- `80` is the listening port.

The output above is an illustrative example.

### 8.5 Check a Specific Port

To check whether a service is listening on TCP port 443:

```bash
sudo ss -tlnp 'sport = :443'
```

If the service is listening, its socket information will appear.

If there is no output, no matching TCP listening socket was found in the current network namespace.

### 8.6 Test a Remote TCP Port

The `nc` (Netcat) command can test whether a remote TCP port is reachable.

```bash
nc -zv example.com 443
```

- `-z` – Check the port without sending application data.
- `-v` – Display detailed output.

A successful connection indicates that the TCP connection was established. It does not necessarily mean the application is working correctly.

If `nc` is not installed on Ubuntu:

```bash
sudo apt install netcat-openbsd
```

## 9. Common Port-Related Problems

Some common problems encountered during server administration include:

| Problem | Possible Reason |
|---|---|
| Connection refused | No service listening or connection actively rejected |
| Connection timeout | Firewall, routing issue, or destination not responding |
| Port already in use | Another process is using the same local address and port |
| Service not accessible remotely | Service bound to localhost or firewall blocking access |
| Wrong service response | Client connected to an unexpected service or port |

### Example: Port Already in Use

Suppose you try to start a web server on port `8080`, but another application is already using it.

Check the port:

```bash
sudo ss -tlnp 'sport = :8080'
```

Identify the process and decide whether to stop it or configure your application to use another available port.

Do not terminate an unknown process without understanding what it does.

## 10. Ports in DevOps and Server Administration

Understanding ports is important when deploying and managing applications.

### 1. Application Deployment

Web applications must listen on a port so that clients or other services can communicate with them.

### 2. Firewall Configuration

Administrators allow or restrict specific ports to control network access.

### 3. Database Communication

Applications communicate with databases through their configured database ports.

### 4. Container Deployment

Containerized applications often use port mapping to make an internal application port accessible through a host port.

For example:

```bash
docker run -d -p 8080:80 nginx
```

Here:

- Host port: `8080`
- Container port: `80`

The host forwards traffic received on port 8080 to port 80 inside the container.

### 5. Troubleshooting

When an application is not accessible, checking its listening port and network accessibility helps identify the problem.

## 11. Key Takeaways

- A port identifies an application endpoint on a system.
- Port numbers range from 0 to 65535.
- TCP and UDP maintain separate port spaces.
- Well-known ports are commonly used by standard services.
- A listening port does not automatically mean remote access is possible.
- Linux `ss` helps inspect listening ports and network connections.
- Firewall rules and service configuration affect port accessibility.
- Understanding ports is essential for application deployment and network troubleshooting.
