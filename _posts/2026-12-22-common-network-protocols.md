---
layout: post
title: "SSH, FTP, SFTP, SMTP & DHCP"
date: 2026-12-22 10:25:00 +0000
categories: [DevOps, Computer Networking]
tags: [networking, ssh, ftp, sftp, smtp, dhcp]
mermaid: true
---

Computers and servers use different network protocols to perform different tasks.

Some protocols allow administrators to access remote servers, some transfer files, some send emails, and others automatically assign IP addresses to devices.

In this article, we will understand five commonly used protocols:

- SSH
- FTP
- SFTP
- SMTP
- DHCP

We will also learn their common ports, differences and importance in DevOps.

## 1. What is SSH?

**SSH (Secure Shell)** is a network protocol used to securely access and manage remote computers over a network.

It allows administrators and developers to connect to servers from another computer.

SSH encrypts communication between the client and the server, protecting login credentials and transmitted data.

### Why Do We Need SSH?

Imagine you have an Ubuntu server in your office and want to manage it from your personal computer.

Instead of physically accessing the server, you can connect remotely using SSH.

Common uses include:

- Remote server administration.
- Running commands on Linux servers.
- Managing cloud virtual machines.
- Secure file transfers.
- Managing application deployments.

### How SSH Works

SSH follows a client-server architecture.

```mermaid
sequenceDiagram
    participant C as SSH Client
    participant S as SSH Server

    C->>S: Connection Request
    S-->>C: Server Identification
    C->>S: Authentication
    S-->>C: Authentication Accepted
    C->>S: Execute Commands
    S-->>C: Command Output
```

After a secure connection is established and the user is authenticated, commands can be executed on the remote server.

### SSH Default Port

| Protocol | Port | Purpose |
|---|---:|---|
| SSH | 22 | Secure remote access |

### Example SSH Command

```bash
ssh username@192.168.1.100
```

This connects to a remote server using the specified username and IP address.

For example:

```bash
ssh ubuntu@192.168.1.100
```

**Note:** SSH server installation, authentication methods and SSH key configuration are covered in the Linux Networking & Security module.

## 2. What is FTP?

**FTP (File Transfer Protocol)** is a network protocol used to transfer files between computers over a network.

It allows users to upload and download files from an FTP server.

### Why Do We Need FTP?

Imagine a company maintains a central server containing application files.

Developers may need to upload files or download existing files from that server.

FTP was traditionally used for these file-transfer operations.

Common uses include:

- Uploading files to a server.
- Downloading files from a server.
- Managing files on remote systems.
- Transferring files between computers.

### How FTP Works

FTP uses a client-server architecture.

A user connects to an FTP server using an FTP client.

```mermaid
sequenceDiagram
    participant C as FTP Client
    participant S as FTP Server

    C->>S: Connect to FTP Server
    S-->>C: Connection Response
    C->>S: Authentication
    S-->>C: Authentication Accepted
    C->>S: Request File Transfer
    S-->>C: Transfer File
```

### FTP Ports

FTP traditionally uses two separate connections:

| Port | Purpose |
|---|---|
| 21 | Control connection |
| 20 | Traditional active-mode data connection |

FTP can use different data ports depending on whether active or passive mode is configured.

### Important FTP Security Limitation

Traditional FTP does not encrypt login credentials or file contents.

This means usernames, passwords and transferred data can potentially be exposed if someone intercepts the communication.

For this reason, traditional FTP is generally unsuitable for transferring sensitive information over untrusted networks.

## 3. What is SFTP?

**SFTP (SSH File Transfer Protocol)** is a secure file-transfer protocol that operates over SSH.

It allows users to upload, download and manage files on remote servers through an encrypted connection.

SFTP is different from traditional FTP.

Although their names are similar, they are separate protocols.

### Why Do We Need SFTP?

Traditional FTP does not provide encryption by itself.

SFTP provides a secure way to transfer files using SSH.

Common uses include:

- Secure application file transfers.
- Uploading backups to remote servers.
- Downloading server logs.
- Managing remote files.
- Transferring sensitive business data.

### How SFTP Works

SFTP uses an established SSH connection to perform file-transfer operations.

```mermaid
sequenceDiagram
    participant C as SFTP Client
    participant S as SSH Server

    C->>S: Establish SSH Connection
    S-->>C: Secure Connection
    C->>S: SFTP File Request
    S-->>C: File Information
    C->>S: Upload or Download Request
    S-->>C: Transfer File Securely
```

### SFTP Default Port

| Protocol | Port | Purpose |
|---|---:|---|
| SFTP | 22 | Secure file transfer over SSH |

SFTP normally uses the same SSH service and port, unless configured differently.

### Example SFTP Command

```bash
sftp username@192.168.1.100
```

After connecting, you can use commands such as:

```bash
ls
pwd
put backup.zip
get application.log
exit
```

| Command | Purpose |
|---|---|
| `ls` | List remote files |
| `pwd` | Show remote working directory |
| `put` | Upload a file |
| `get` | Download a file |
| `exit` | Close the SFTP session |

## 4. FTP vs SFTP

Both protocols are used for file transfers, but their security and connection methods are different.

| Feature | FTP | SFTP |
|---|---|---|
| Full Form | File Transfer Protocol | SSH File Transfer Protocol |
| Security | No built-in encryption | Encrypted through SSH |
| Default Port | 21 (control) | 22 |
| Connection | Separate control and data connections | SSH connection |
| Authentication | Username and password commonly | SSH-supported authentication |
| Data Protection | Not encrypted by default | Encrypted |
| Recommended Use | Controlled legacy environments | Secure file transfers |

**Important:** FTPS is another protocol that adds TLS security to FTP. FTPS and SFTP are not the same protocol.

## 5. What is SMTP?

**SMTP (Simple Mail Transfer Protocol)** is a network protocol used to send emails.

It is commonly used when:

- An email application sends a message to a mail server.
- A mail server transfers an email to another mail server.
- An application sends automated notification emails.

For example, when you register on a website and receive a confirmation email, the application may use an SMTP service to send that message.

### How SMTP Works

SMTP handles the sending and transfer of email messages.

```mermaid
sequenceDiagram
    participant A as Email Application
    participant S as Sender Mail Server
    participant R as Receiver Mail Server
    participant U as Recipient

    A->>S: Submit Email
    S->>R: Transfer Email Using SMTP
    R-->>S: Delivery Response
    U->>R: Access Received Email
```

The recipient normally reads the delivered email using a separate email-access protocol such as IMAP or POP3.

### SMTP Ports

| Port | Purpose |
|---|---|
| 25 | Server-to-server SMTP transfer |
| 587 | Message submission, commonly with STARTTLS |
| 465 | Message submission using implicit TLS |

Port 587 is commonly used by applications and email clients to submit outgoing messages securely.

### SMTP in Applications

Web applications often need to send emails for:

- User registration.
- Password reset links.
- Account verification.
- Payment notifications.
- System alerts.

For example, a Laravel application can use SMTP configuration to send emails through an email service provider.

## 6. What is DHCP?

**DHCP (Dynamic Host Configuration Protocol)** automatically provides network configuration to devices.

When a device joins a network, DHCP can assign the required network settings without manually configuring each device.

These settings commonly include:

- IP address.
- Subnet mask or prefix.
- Default gateway.
- DNS server addresses.
- Lease duration.

### Why Do We Need DHCP?

Imagine an office has 100 computers.

Configuring the IP address, subnet mask, gateway and DNS settings manually on every computer would take considerable time.

DHCP simplifies this process by automatically providing network configuration.

### How DHCP Works

DHCP uses a process commonly called **DORA**:

1. Discover
2. Offer
3. Request
4. Acknowledge

```mermaid
sequenceDiagram
    participant C as Client
    participant D as DHCP Server

    C->>D: DHCP Discover
    D-->>C: DHCP Offer
    C->>D: DHCP Request
    D-->>C: DHCP Acknowledge
    Note over C: Network Configuration Applied
```

### DHCP Default Ports

| Port | Purpose |
|---|---|
| UDP 67 | DHCP Server |
| UDP 68 | DHCP Client |

DHCP uses UDP to exchange configuration messages between clients and servers.

### DHCP Lease

A DHCP server normally assigns an IP address for a specific period called a **lease**.

Before the lease expires, the client can attempt to renew it.

If the lease is not renewed, the address may eventually become available for another device.

**Note:** The complete DORA process and static vs dynamic IP configuration are explained in the earlier Static vs Dynamic IP article.

## 7. Common Ports and Protocols

Understanding default ports helps when configuring firewalls and troubleshooting network connections.

| Protocol | Default Port | Transport | Main Purpose |
|---|---:|---|---|
| SSH | 22 | TCP | Secure remote access |
| FTP | 21 | TCP | Control connection |
| FTP | 20 | TCP | Traditional active-mode data |
| SFTP | 22 | TCP | Secure file transfer |
| SMTP | 25 | TCP | Email server transfer |
| SMTP | 587 | TCP | Email submission |
| SMTP | 465 | TCP | Secure email submission |
| DHCP Server | 67 | UDP | IP configuration |
| DHCP Client | 68 | UDP | IP configuration |

**Important:** These are common default ports. Administrators can configure services to use different ports.

## 8. How These Protocols Are Used in DevOps

These protocols are useful in different stages of application deployment and infrastructure management.

### 1. SSH – Remote Server Management

DevOps engineers use SSH to connect to remote Linux servers.

It is useful for:

- Managing cloud servers.
- Running deployment commands.
- Checking application status.
- Performing server administration.

### 2. FTP / SFTP – File Transfers

SFTP can be used to transfer application files, backups and logs securely between systems.

Traditional FTP may still exist in older environments, but secure alternatives are generally preferred.

### 3. SMTP – Application Notifications

Applications and monitoring systems can use SMTP to send:

- Deployment notifications.
- Password reset emails.
- Application alerts.
- System notifications.

### 4. DHCP – Network Configuration

DHCP automatically assigns network settings to devices in office networks and other environments.

Understanding DHCP helps when investigating IP configuration and network connectivity problems.

## 9. Key Takeaways

- SSH provides secure remote access to computers and servers.
- FTP is used for file transfers but does not encrypt communication by default.
- SFTP provides secure file transfers over SSH.
- FTPS and SFTP are different protocols.
- SMTP is used to send and transfer email messages.
- DHCP automatically provides IP configuration to network devices.
- SSH and SFTP commonly use TCP port 22.
- SMTP commonly uses ports 25, 587 and 465.
- DHCP uses UDP ports 67 and 68.
- Understanding these protocols helps with server administration, application deployment and network troubleshooting.

These protocols are important building blocks when working with Linux servers, web applications and DevOps infrastructure.
