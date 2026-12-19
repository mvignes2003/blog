---
layout: post
title: "UFW Firewall Configuration"
date: 2026-12-19 12:20:00 +0000
categories: [DevOps, Linux Administration]
tags: [linux, firewall, ufw, security]
mermaid: true
---

A Linux server may provide services such as SSH, web applications, and databases.

These services communicate with other devices through network connections.

However, not every incoming connection should be allowed.

A server needs a way to control which network connections are permitted and which should be blocked.

A **Firewall** helps protect a system by controlling incoming and outgoing network traffic.

Ubuntu provides a firewall management tool called **UFW**.

In this article, we will learn what a firewall is, how UFW works, and how to configure firewall rules on Ubuntu Server.

## 1. What is a Firewall?

A firewall is a security system that controls network traffic entering or leaving a computer or network.

It uses rules to decide whether network traffic should be allowed or blocked.

For example:

- Allow SSH connections for remote administration.
- Allow HTTP traffic for websites.
- Allow HTTPS traffic for secure websites.
- Block unnecessary incoming connections.

### How a Firewall Works

```mermaid
flowchart TD
    A["Incoming Network Traffic"] --> B["Firewall"]
    B --> C{"Firewall Rules"}
    C -->|"Allowed"| D["Server Receives Traffic"]
    C -->|"Blocked"| E["Connection Rejected or Dropped"]
```

A firewall helps reduce unauthorized network access.

## 2. What is UFW?

UFW stands for **Uncomplicated Firewall**.

It is a firewall management tool commonly used on Ubuntu and other Linux distributions.

UFW provides simple commands to manage firewall rules without requiring administrators to work directly with complex low-level firewall configurations.

For example:

```bash
sudo ufw enable
```

This enables the UFW firewall.

```bash
sudo ufw status
```

This displays the current firewall status.

UFW manages firewall rules through the Linux firewall infrastructure.

## 3. Understanding Incoming and Outgoing Traffic

Firewall rules commonly control two types of traffic.

**Incoming Traffic**

Traffic coming from another device to your Linux server.

For example:

- SSH connection to your server.
- Browser request to your web server.
- Database connection from an application server.

**Outgoing Traffic**

Traffic sent from your Linux server to another device.

For example:

- Accessing a website.
- Downloading software packages.
- Connecting to an external database.

### Understanding Firewall Directions

```mermaid
flowchart TD
    A["Other Devices"] -->|"Incoming Traffic"| B["Linux Server"]
    B -->|"Outgoing Traffic"| C["Internet or Other Servers"]
    D["Firewall Rules"] -.-> B
```

UFW allows administrators to configure rules for both directions.

## 4. Checking UFW Status

Before configuring the firewall, check whether UFW is installed and enabled.

Run:

```bash
sudo ufw status
```

Example output:

```text
Status: inactive
```

This means the UFW firewall is currently disabled.

To display detailed firewall information:

```bash
sudo ufw status verbose
```

This displays the firewall status and default policies.

## 5. Understanding Default Firewall Policies

Before enabling a firewall, it is important to understand its default policies.

A common server configuration is:

- Deny incoming connections by default.
- Allow outgoing connections by default.

To configure these policies:

```bash
sudo ufw default deny incoming
```

This blocks incoming connections unless an allow rule permits them.

```bash
sudo ufw default allow outgoing
```

This allows outgoing connections by default.

You can verify the configuration using:

```bash
sudo ufw status verbose
```

**Important:** These policies do not automatically block every type of network traffic. Existing rules and other firewall settings may also affect the final result.

## 6. Understanding Common Network Ports

Before creating firewall rules, we need to understand ports.

A port is a communication endpoint used by network services.

Common ports include:

| Port | Service | Purpose |
|---|---|---|
| 22 | SSH | Remote server access |
| 80 | HTTP | Web traffic |
| 443 | HTTPS | Secure web traffic |
| 3306 | MySQL | Database communication |
| 5432 | PostgreSQL | Database communication |

For example, when someone accesses a website using HTTP, the connection commonly uses port 80.

When accessing a website using HTTPS, the connection commonly uses port 443.

## 7. Allowing SSH Connections

SSH commonly uses port 22.

Before enabling UFW on a remote server, allow SSH access.

Run:

```bash
sudo ufw allow OpenSSH
```

This allows incoming connections using the OpenSSH application profile.

You can also allow port 22 directly:

```bash
sudo ufw allow 22/tcp
```

Here:

- `22` is the SSH port.
- `tcp` specifies the TCP protocol.

To check the rule:

```bash
sudo ufw status
```

**Important:** Always configure and verify the SSH allow rule before enabling UFW on a remote server. Otherwise, you may lose remote access.

## 8. Enabling the UFW Firewall

After configuring the required rules, enable the firewall.

Run:

```bash
sudo ufw enable
```

You may receive a warning about existing SSH connections.

Confirm the operation if you have already allowed SSH and verified that the rule is correct.

Check the status:

```bash
sudo ufw status
```

Expected output:

```text
Status: active
```

The firewall is now enabled.

## 9. Allowing HTTP and HTTPS Traffic

If your Linux server hosts a website, it needs to accept web traffic.

### Allow HTTP

```bash
sudo ufw allow 80/tcp
```

This allows incoming HTTP connections.

### Allow HTTPS

```bash
sudo ufw allow 443/tcp
```

This allows incoming HTTPS connections.

You can also use application profiles when they are available:

```bash
sudo ufw allow 'Nginx Full'
```

This allows both HTTP and HTTPS using the Nginx Full profile.

To check available application profiles:

```bash
sudo ufw app list
```

To view a particular profile:

```bash
sudo ufw app info 'Nginx Full'
```

## 10. Blocking a Port

Sometimes, you may need to block incoming connections to a particular port.

For example:

```bash
sudo ufw deny 3306/tcp
```

This adds a rule to deny incoming TCP connections on port 3306.

This can be useful when a database should not accept direct external connections.

**Important:** A firewall rule is only one layer of protection. Database access should also be restricted through the database server's own configuration and authentication.

## 11. Allowing a Specific IP Address

You can restrict access to a service by allowing only a particular IP address.

For example, allow SSH from:

```text
192.168.1.50
```

Run:

```bash
sudo ufw allow from 192.168.1.50 to any port 22 proto tcp
```

This allows SSH connections from that IP address.

To allow a particular IP address to access another port:

```bash
sudo ufw allow from 192.168.1.50 to any port 3306 proto tcp
```

This can be useful when a database server should accept connections only from a trusted application server.

Use the actual trusted IP address in your environment.

## 12. Denying a Specific IP Address

You can also block incoming traffic from a particular IP address.

For example:

```bash
sudo ufw deny from 192.168.1.60
```

This creates a rule to deny traffic from that source address.

To check the firewall rules:

```bash
sudo ufw status numbered
```

The output displays rules with numbers.

## 13. Deleting Firewall Rules

Sometimes, an existing firewall rule is no longer required.

You can delete a rule using its number.

First, list numbered rules:

```bash
sudo ufw status numbered
```

Example:

```text
[ 1] 22/tcp ALLOW IN Anywhere
[ 2] 80/tcp ALLOW IN Anywhere
[ 3] 443/tcp ALLOW IN Anywhere
```

To delete rule number 2:

```bash
sudo ufw delete 2
```

UFW asks for confirmation before deleting the rule.

You can also delete a rule by specifying the original rule:

```bash
sudo ufw delete allow 80/tcp
```

Always check the rules again after deleting them.

**Note:** Rule numbers may change after deleting a rule. Check the numbered list again before deleting another rule.

## 14. Resetting UFW Rules

If you want to remove all UFW rules and return to its initial configuration, use:

```bash
sudo ufw reset
```

This removes existing UFW rules and disables the firewall.

**Warning:** This is a destructive configuration change. It may remove important security rules. Do not use it on a production server without reviewing the impact.

## 15. Disabling UFW

To temporarily disable the UFW firewall:

```bash
sudo ufw disable
```

Check the status:

```bash
sudo ufw status
```

Expected output:

```text
Status: inactive
```

Disabling UFW stops it from enforcing its configured rules.

Avoid disabling the firewall on production servers unless necessary.

## 16. Viewing Firewall Logs

Firewall logs help administrators investigate network traffic and blocked connections.

To enable UFW logging:

```bash
sudo ufw logging on
```

To check the logging level:

```bash
sudo ufw status verbose
```

On Ubuntu systems, UFW-related messages may be available through the system journal.

You can inspect them using:

```bash
sudo journalctl -k -f
```

Depending on the system's logging configuration, firewall messages may also appear in:

```bash
sudo grep -i UFW /var/log/ufw.log
```

The log file may not exist or may be managed differently on every system.

## 17. Example: Basic Web Server Firewall Configuration

Imagine you have an Ubuntu server running a web application.

The server needs:

- SSH for remote administration.
- HTTP for website access.
- HTTPS for secure website access.

A basic UFW configuration could be:

**Step 1: Set default policies**

```bash
sudo ufw default deny incoming
sudo ufw default allow outgoing
```

**Step 2: Allow SSH**

```bash
sudo ufw allow OpenSSH
```

**Step 3: Allow HTTP**

```bash
sudo ufw allow 80/tcp
```

**Step 4: Allow HTTPS**

```bash
sudo ufw allow 443/tcp
```

**Step 5: Enable the firewall**

```bash
sudo ufw enable
```

**Step 6: Verify the configuration**

```bash
sudo ufw status verbose
```

A simplified firewall configuration looks like this:

```mermaid
flowchart TD
    A["Incoming Connections"] --> B["UFW Firewall"]
    B --> C{"Check Rules"}
    C -->|"Port 22"| D["Allow SSH"]
    C -->|"Port 80"| E["Allow HTTP"]
    C -->|"Port 443"| F["Allow HTTPS"]
    C -->|"Other Unallowed Ports"| G["Deny Incoming Traffic"]
```

This is a basic example. Production firewall rules should be designed according to the actual services and network requirements.

## 18. Common Mistakes to Avoid

When configuring UFW, avoid these mistakes:

- Enabling UFW before allowing SSH on a remote server.
- Blocking ports required by running applications.
- Allowing database ports unnecessarily.
- Forgetting to verify firewall rules.
- Deleting important rules accidentally.
- Disabling the firewall without understanding the impact.
- Assuming that allowing a port automatically makes a service available.

Remember that a firewall rule allows or blocks network traffic. The application itself must also be running and listening on the correct port.

## 19. Why UFW Matters in DevOps

Firewall configuration is an important part of Linux server security.

DevOps engineers use firewall rules to:

- Protect application servers.
- Control access to SSH.
- Allow web traffic.
- Restrict database connections.
- Reduce unnecessary network exposure.
- Troubleshoot blocked network connections.

For example, when deploying a web application, you may allow ports 80 and 443 for users while restricting database access to trusted application servers.

This helps protect server infrastructure.

## Key Takeaways

- A firewall controls incoming and outgoing network traffic.
- UFW stands for Uncomplicated Firewall.
- `ufw status` checks firewall status.
- `ufw default deny incoming` blocks incoming traffic by default.
- `ufw allow` permits network connections.
- `ufw deny` blocks network connections.
- SSH commonly uses port 22.
- HTTP uses port 80.
- HTTPS uses port 443.
- `ufw status numbered` displays numbered firewall rules.
- `ufw delete` removes firewall rules.
- `ufw logging on` enables firewall logging.
- Always allow SSH before enabling UFW on a remote server.
- Firewall configuration is an important part of DevOps security.
