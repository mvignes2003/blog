---
layout: post
title: "iptables and nftables Fundamentals"
date: 2026-12-19 12:25:00 +0000
categories: [DevOps, Linux Administration]
tags: [linux, firewall, iptables, nftables]
mermaid: true
---

A firewall controls the network traffic entering and leaving a Linux system.

In the previous topic, we learned about UFW, a simple tool for managing firewall rules.

Linux also provides lower-level firewall tools called **iptables** and **nftables**.

These tools help administrators control network traffic in more detail.

Let's understand how they work.

## 1. What Are iptables and nftables?

**iptables** and **nftables** are tools and frameworks used to manage network traffic rules in Linux.

They help administrators decide:

- Which network traffic should be allowed?
- Which traffic should be blocked?
- Which traffic should be forwarded?
- How should network packets be handled?

For example:

A Linux server may need to:

- Allow SSH connections.
- Allow website traffic through HTTP and HTTPS.
- Block unwanted incoming connections.
- Forward traffic between networks.

iptables and nftables help configure these rules.

## 2. Understanding Linux Packet Filtering

When data travels through a network, it is divided into small units called **packets**.

A firewall checks these packets against configured rules.

Based on the rules, it decides whether to:

- ACCEPT – Allow the packet.
- DROP – Silently discard the packet.
- REJECT – Block the packet and send a rejection response.

### Simple Firewall Flow

```mermaid
flowchart TD
    A["Network Packet Arrives"] --> B["Firewall Checks Rules"]
    B --> C{"Does It Match a Rule?"}
    C -->|"Allow Rule"| D["ACCEPT"]
    C -->|"Block Rule"| E["DROP"]
    C -->|"Reject Rule"| F["REJECT"]
    C -->|"No Matching Rule"| G["Check Default Policy"]
```

The firewall processes rules to decide what happens to network traffic.

## 3. Understanding Tables and Chains

In iptables, firewall rules are organized using **tables** and **chains**.

### What Is a Table?

A table groups rules based on their purpose.

Some commonly used iptables tables are:

| Table | Purpose |
|---|---|
| filter | Allows or blocks network traffic |
| nat | Changes source or destination addresses |
| mangle | Modifies packet information |

The `filter` table is commonly used for basic firewall rules.

### What Is a Chain?

A chain is a collection of firewall rules.

Common chains in the filter table:

| Chain | Purpose |
|---|---|
| INPUT | Controls traffic coming into the server |
| OUTPUT | Controls traffic leaving the server |
| FORWARD | Controls traffic passing through the server |

### Understanding Packet Direction

```mermaid
flowchart TD
    A["Network Traffic"] --> B{"Traffic Direction"}
    B -->|"Coming into server"| C["INPUT"]
    B -->|"Leaving server"| D["OUTPUT"]
    B -->|"Passing through server"| E["FORWARD"]
```

Example:

- A user connects to your server through SSH – INPUT.
- Your server connects to an external website – OUTPUT.
- Your Linux machine routes traffic between two networks – FORWARD.

## 4. Checking Existing iptables Rules

Before changing firewall settings, always check the existing rules.

### List Firewall Rules

```bash
sudo iptables -L
```

This displays the rules in the default filter table.

### Display Rules with More Details

```bash
sudo iptables -L -n -v
```

Explanation:

- `-L` – List rules.
- `-n` – Display IP addresses and port numbers without name lookups.
- `-v` – Show additional details such as packet counts.

### Check NAT Rules

```bash
sudo iptables -t nat -L -n -v
```

The `nat` table is used for network address translation.

## 5. Basic iptables Commands

Let's understand some commonly used commands.

### Allow SSH Traffic

SSH commonly uses port 22.

```bash
sudo iptables -A INPUT -p tcp --dport 22 -j ACCEPT
```

Explanation:

- `-A INPUT` – Add a rule to the INPUT chain.
- `-p tcp` – Match TCP traffic.
- `--dport 22` – Match destination port 22.
- `-j ACCEPT` – Allow matching traffic.

### Allow HTTP Traffic

HTTP commonly uses port 80.

```bash
sudo iptables -A INPUT -p tcp --dport 80 -j ACCEPT
```

### Allow HTTPS Traffic

HTTPS commonly uses port 443.

```bash
sudo iptables -A INPUT -p tcp --dport 443 -j ACCEPT
```

### Allow Loopback Traffic

The loopback interface allows a system to communicate with itself.

```bash
sudo iptables -A INPUT -i lo -j ACCEPT
```

### Allow Established Connections

This allows traffic belonging to connections that are already established or related.

```bash
sudo iptables -A INPUT -m conntrack --ctstate ESTABLISHED,RELATED -j ACCEPT
```

### Set Default Policies

A default policy decides what happens when a packet does not match any rule in a chain.

Allow outgoing traffic:

```bash
sudo iptables -P OUTPUT ACCEPT
```

Block incoming traffic by default:

```bash
sudo iptables -P INPUT DROP
```

**Important:** Never change the default INPUT policy to DROP on a remote server without first ensuring that SSH access is allowed and tested.

Rule order matters. If a packet matches an earlier rule, later rules may not be checked.

Always understand the existing rules before changing them.

### View Rules with Line Numbers

```bash
sudo iptables -L INPUT -n --line-numbers
```

### Delete a Rule

For example, delete rule number 2 from INPUT:

```bash
sudo iptables -D INPUT 2
```

Always verify the rule number before deleting it.

## 6. What Is nftables?

**nftables** is the modern Linux framework used for packet filtering and firewall management.

It was introduced to provide a more flexible and unified approach to managing firewall rules.

It supports:

- Packet filtering
- Network address translation
- Traffic classification
- Network traffic control

nftables is designed to replace the older iptables framework.

However, many Linux systems still support iptables commands for compatibility.

### Check nftables Installation

```bash
nft --version
```

If the command is not available, install it on Ubuntu:

```bash
sudo apt update
sudo apt install nftables
```

## 7. Understanding nftables Tables, Chains and Rules

nftables also uses tables, chains and rules.

Their purpose is similar to the concepts we learned in iptables.

**Table:**

A table groups related firewall chains and rules.

**Chain:**

A chain contains rules that process network packets.

**Rule:**

A rule defines what action should happen when traffic matches certain conditions.

### Basic Structure

```mermaid
flowchart TD
    A["nftables"] --> B["Table"]
    B --> C["Chain"]
    C --> D["Rule 1"]
    C --> E["Rule 2"]
    C --> F["Rule 3"]
```

Unlike iptables, nftables does not use the same fixed set of table names and chains.

You create tables and chains based on your firewall requirements.

## 8. Basic nftables Commands

Let's learn some useful commands.

### List All Firewall Rules

```bash
sudo nft list ruleset
```

This displays the complete nftables configuration currently loaded in the kernel.

### List Available Tables

```bash
sudo nft list tables
```

### Display a Specific Table

```bash
sudo nft list table inet filter
```

This command displays the `filter` table in the `inet` family, if it exists.

### Check nftables Service

```bash
sudo systemctl status nftables
```

### Start nftables Service

```bash
sudo systemctl start nftables
```

### Enable nftables at Boot

```bash
sudo systemctl enable nftables
```

These service commands manage the nftables service. They do not automatically create firewall rules.

## 9. iptables vs nftables

Both tools manage Linux firewall rules, but they have some differences.

| Feature | iptables | nftables |
|---|---|---|
| Purpose | Firewall rule management | Modern firewall rule management |
| Design | Older framework | Newer framework |
| Rule management | Separate tools for different protocols | Unified framework |
| Configuration | Uses tables and chains | Uses tables, chains and rules |
| Flexibility | Traditional rule management | More flexible rule management |
| Linux support | Still widely supported | Modern Linux firewall framework |

### Important Note

On modern Linux distributions, the `iptables` command may use the nftables backend.

Check it using:

```bash
sudo iptables --version
```

You may see output similar to:

```text
iptables v1.8.x (nf_tables)
```

This means the iptables command is using the nftables backend.

So, iptables commands and nftables are not always completely separate on modern systems.

## 10. Relationship Between UFW, iptables and nftables

We have now learned three firewall-related tools:

- UFW
- iptables
- nftables

But how are they connected?

**UFW** is a simpler firewall management tool.

It provides an easier way to configure firewall rules without manually writing lower-level rules.

iptables and nftables provide more direct control over firewall configuration.

### Understanding Their Relationship

```mermaid
flowchart TD
    A["Firewall Management"] --> B["UFW"]
    A --> C["iptables"]
    A --> D["nftables"]
    B --> E["Uses Linux Firewall Mechanisms"]
    C --> F["iptables Rules Interface"]
    D --> G["Modern Linux Firewall Framework"]
```

**Important:**

UFW may use iptables-compatible or nftables-backed mechanisms depending on the Linux distribution and configuration.

Avoid manually changing rules managed by UFW or another firewall manager. Mixing firewall managers can cause unexpected results.

## 11. Saving Firewall Rules Permanently

By default, firewall rules created using iptables may not survive a system reboot.

To preserve iptables rules on Ubuntu, one commonly used option is:

```bash
sudo apt install iptables-persistent
```

The related service is:

```bash
sudo systemctl status netfilter-persistent
```

You can save the current rules using:

```bash
sudo netfilter-persistent save
```

For nftables, the configuration is commonly stored in:

```text
/etc/nftables.conf
```

The nftables service can load rules from this configuration during startup.

To check the configuration:

```bash
sudo cat /etc/nftables.conf
```

**Important:** Persistence methods depend on the firewall manager and distribution configuration.

Choose one firewall management approach and avoid mixing UFW, manually managed iptables rules and nftables configurations without understanding how they interact.

## 12. Why Are iptables and nftables Important in DevOps?

DevOps engineers work with servers, applications, containers and cloud infrastructure.

Firewall rules help protect these systems.

Some real-world examples include:

- Allowing SSH access for server administration.
- Allowing HTTP and HTTPS traffic for web applications.
- Blocking unnecessary network ports.
- Controlling communication between servers.
- Managing traffic between different networks.
- Understanding firewall behaviour when troubleshooting application connectivity.

For example:

When a website is not accessible, the application may be running correctly, but a firewall rule could be blocking the required port.

Understanding firewall rules helps identify such problems.

## Key Takeaways

- iptables and nftables manage Linux network traffic rules.
- Packet filtering controls which network packets are allowed or blocked.
- Tables group firewall rules based on their purpose.
- Chains determine how packets are processed.
- INPUT, OUTPUT and FORWARD are important iptables chains.
- nftables is the modern Linux firewall framework.
- UFW provides a simpler way to manage firewall settings.
- Firewall rules must be configured carefully to avoid losing server access.
- Persistent firewall configuration helps maintain rules after reboot.

Understanding these tools is an important step towards managing and securing Linux servers.
