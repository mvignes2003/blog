---
layout: post
title: "DNS Fundamentals and Resolution"
date: 2026-12-22 10:30:00 +0000
categories: [DevOps, Computer Networking]
tags: [networking, dns, domain-name, dns-resolution]
mermaid: true
---

When you open a website, you usually enter a domain name such as `google.com` instead of typing its IP address.

But computers use IP addresses to communicate with other systems.

How does your browser find the correct IP address for a domain name?

This is where **DNS (Domain Name System)** comes into play.

DNS translates domain names into IP addresses and helps applications locate services across networks.

In this article, we will understand DNS, its hierarchy, how DNS resolution works and why it is important in DevOps.

## 1. What is DNS?

**DNS (Domain Name System)** is a distributed naming system that translates human-readable domain names into IP addresses.

For example:

```text
Domain Name: google.com
IP Address:  142.250.183.14
```

The IP address above is only an example. The actual address returned by DNS can vary depending on location, network and DNS configuration.

Instead of remembering numerical IP addresses, users can access websites using easy-to-remember domain names.

### Why Do We Need DNS?

Imagine you want to visit a website.

Without DNS, you would need to remember the server's IP address.

For example:

```text
https://google.com
```

Your browser needs to discover the appropriate IP address before it can establish communication with the server.

DNS makes this process easier by providing a system to look up domain names.

**Main purposes of DNS:**

- Converts domain names into IP addresses.
- Helps applications locate servers.
- Supports email delivery through DNS records.
- Allows services to use domain names instead of fixed IP addresses.
- Helps distribute traffic across multiple servers.

## 2. Domain Name vs IP Address

A domain name and an IP address are related, but they serve different purposes.

| Feature | Domain Name | IP Address |
|---|---|---|
| Purpose | Human-readable name | Network address |
| Format | Text-based | Numeric or hexadecimal |
| Example | `example.com` | `93.184.216.34` |
| Usage | Access websites and services | Identify network destinations |
| Management | Registered through domain registrars | Assigned through network or hosting configuration |

### Example

Imagine a company hosts its website on a server.

```text
Website: example.com
Server:  93.184.216.34
```

Users enter the domain name in their browsers.

DNS helps the browser discover the corresponding IP address.

The browser can then communicate with the server.

## 3. Understanding DNS Hierarchy

DNS follows a hierarchical structure.

It contains different levels of servers that work together to find information about domain names.

The main components are:

1. Root DNS Servers
2. Top-Level Domain (TLD) Servers
3. Authoritative DNS Servers

### DNS Hierarchy Diagram

```mermaid
flowchart TD
    A["Root DNS Servers (.)"]
    B["TLD DNS Servers (.com)"]
    C["Authoritative DNS Server"]
    D["DNS Record for example.com"]
    A --> B
    B --> C
    C --> D
```

### 1. Root DNS Servers

Root DNS servers are at the top of the DNS hierarchy.

They help resolvers find the appropriate TLD name servers.

They do not normally provide the final IP address for a website.

There are 13 named root server identities, operated by multiple organizations and served through many distributed instances worldwide.

### 2. TLD DNS Servers

**TLD (Top-Level Domain)** servers manage information about domain extensions.

Examples include:

- `.com`
- `.org`
- `.net`
- `.in`
- `.edu`

When a resolver asks about `example.com`, the root server can direct it to the appropriate `.com` TLD servers.

### 3. Authoritative DNS Servers

Authoritative DNS servers contain the actual DNS records for a domain.

For example, they may provide:

```text
example.com → 93.184.216.34
```

They can also provide information about mail servers, aliases and other DNS records.

The authoritative server provides the final DNS answer for the records it manages.

## 4. How DNS Resolution Works

**DNS Resolution** is the process of finding the IP address associated with a domain name.

When a user enters a website address, the system performs a DNS lookup to discover the required information.

Let's understand the process.

### Step-by-Step DNS Resolution

```mermaid
sequenceDiagram
    participant U as User / Browser
    participant R as DNS Resolver
    participant Root as Root Server
    participant TLD as TLD Server
    participant A as Authoritative Server

    U->>R: Query example.com
    R->>Root: Find .com Name Server
    Root-->>R: TLD Server Information
    R->>TLD: Find example.com Name Server
    TLD-->>R: Authoritative Server Information
    R->>A: Query example.com A Record
    A-->>R: IP Address
    R-->>U: DNS Response
```

### Step 1 – User Enters a Domain Name

The user enters:

```text
https://example.com
```

The browser needs the IP address associated with the hostname.

### Step 2 – DNS Resolver Checks Available Information

The device or its configured DNS resolver checks whether the answer is already available in its cache.

If a valid cached answer exists, it can be returned without performing the complete lookup again.

### Step 3 – Root Server Lookup

If the resolver does not have the answer cached, it can query a root DNS server.

The root server provides information about the appropriate TLD servers.

### Step 4 – TLD Server Lookup

The resolver contacts the relevant TLD server.

For `example.com`, it contacts a `.com` TLD server.

The TLD server provides information about the domain's authoritative name servers.

### Step 5 – Authoritative Server Lookup

The resolver contacts the authoritative DNS server.

The authoritative server provides the requested DNS record.

For example:

```text
example.com → 93.184.216.34
```

### Step 6 – DNS Response

The resolver returns the answer to the client.

The answer may be cached for future requests according to its Time To Live (TTL).

The browser can then use the IP address to establish a connection with the website.

**Important:** This is a simplified lookup flow. In practice, the resolver may follow cached delegations, use different authoritative servers or obtain answers through other DNS mechanisms.

## 5. What is a DNS Resolver?

A **DNS Resolver** is a service that receives DNS queries from clients and finds the requested DNS information.

It is commonly called a recursive resolver when it performs the lookup on behalf of the client.

Examples of public DNS resolvers include:

| Provider | IPv4 Address |
|---|---|
| Google DNS | `8.8.8.8` |
| Cloudflare DNS | `1.1.1.1` |
| Quad9 DNS | `9.9.9.9` |

A device may use a DNS resolver provided by:

- An Internet Service Provider (ISP).
- A public DNS provider.
- An organization's internal network.
- A cloud networking environment.

The resolver helps clients find DNS information without requiring them to contact root, TLD and authoritative servers directly.

## 6. Recursive vs Iterative DNS Queries

DNS lookups can involve two important query types.

### 1. Recursive Query

In a recursive query, the client asks the DNS resolver to provide a complete answer.

The resolver takes responsibility for finding the answer.

If the answer is not cached, the resolver performs the required lookup process.

**Example:**

```text
Client → DNS Resolver

Question:
What is the IP address of example.com?

Expected:
Final DNS answer or an error.
```

### 2. Iterative Query

In an iterative query, a DNS server may return a referral to another DNS server instead of finding the complete answer itself.

The resolver then contacts the referred server.

**Example:**

```text
Resolver → Root Server
Root Server → .com TLD Server

Resolver → .com TLD Server
TLD Server → Authoritative Server

Resolver → Authoritative Server
Authoritative Server → Final DNS Answer
```

### Comparison

| Feature | Recursive Query | Iterative Query |
|---|---|---|
| Responsibility | Server finds the complete answer | Server provides the best available answer or referral |
| Common Usage | Client to recursive resolver | Resolver to DNS hierarchy |
| Result | Final answer or error | Answer or referral |
| Main Purpose | Simplifies client lookup | Helps resolvers discover DNS information |

## 7. What is DNS Cache and TTL?

A **DNS Cache** stores previously obtained DNS information so that the same lookup does not need to be repeated unnecessarily.

Caching improves performance and reduces DNS query traffic.

DNS information may be cached at different locations:

- Browser DNS cache.
- Operating system or local DNS cache.
- Recursive DNS resolver cache.

### What is TTL?

**TTL (Time To Live)** specifies how long a DNS record may be cached.

It is generally measured in seconds.

**Example:**

```text
Domain: example.com
IP:     93.184.216.34
TTL:    3600 seconds
```

Here, the record can be cached for up to 3600 seconds (1 hour), subject to DNS caching behavior.

After the TTL expires, the resolver may need to obtain a fresh answer.

### Why is DNS Caching Important?

- Reduces repeated DNS queries.
- Improves lookup performance.
- Reduces load on DNS infrastructure.
- Helps applications resolve frequently used domain names faster.

**Important:** Changing a DNS record does not mean every user immediately receives the new value. Existing cached records may remain available until their TTL expires.

## 8. Common DNS Query Types

DNS supports different query types depending on the information being requested.

### 1. A Record

Maps a domain name to an IPv4 address.

```text
example.com → 93.184.216.34
```

### 2. AAAA Record

Maps a domain name to an IPv6 address.

```text
example.com → 2606:2800:220:1:248:1893:25c8:1946
```

### 3. CNAME Record

Creates an alias from one domain name to another domain name.

```text
www.example.com → example.com
```

### 4. MX Record

Identifies the mail servers responsible for receiving email for a domain.

```text
example.com → mail.example.com
```

### 5. TXT Record

Stores text information associated with a domain.

It is commonly used for domain verification and email security configurations.

### 6. NS Record

Identifies the authoritative name servers for a domain.

**Note:** DNS record types and their configuration will be explained in detail in the next article.

## 9. DNS in Linux

Linux provides useful commands for checking DNS configuration and resolving domain names.

### 1. Check DNS Configuration

```bash
cat /etc/resolv.conf
```

Displays DNS resolver configuration available through this file.

**Example Output:**

```text
nameserver 127.0.0.53
options edns0 trust-ad
search localdomain
```

On systems using `systemd-resolved`, `127.0.0.53` may be a local DNS stub resolver rather than the actual upstream DNS server.

### 2. Check DNS Resolution Using getent

```bash
getent hosts example.com
```

Uses the system's configured name-resolution mechanism to look up the hostname.

**Example Output:**

```text
93.184.216.34 example.com
```

The actual output can vary depending on the DNS response and system configuration.

### 3. Check DNS Using nslookup

```bash
nslookup example.com
```

Queries DNS information for the specified domain.

**Example Output:**

```text
Server:         127.0.0.53
Address:        127.0.0.53#53

Non-authoritative answer:
Name:   example.com
Address: 93.184.216.34
```

### 4. Check DNS Using dig

```bash
dig example.com
```

Displays detailed DNS query and response information.

**Example Output:**

```text
;; QUESTION SECTION:
;example.com.       IN      A

;; ANSWER SECTION:
example.com.  3600  IN      A  93.184.216.34

;; Query time: 25 msec
;; SERVER: 127.0.0.53#53
```

Important fields:

- `A` – Requested record type.
- `3600` – TTL in seconds.
- `IN` – Internet DNS class.
- `93.184.216.34` – Example IPv4 answer.
- `Query time` – Time taken to receive the response.

### 5. Query a Specific DNS Resolver

```bash
dig @8.8.8.8 example.com
```

Sends the DNS query to Google's public DNS resolver instead of relying on the system's default resolver.

### 6. Check DNS Resolution for IPv6

```bash
dig AAAA example.com
```

Requests the IPv6 address record for the domain.

### Installing DNS Tools

If `dig` or `nslookup` is unavailable on Ubuntu, install the DNS utilities package:

```bash
sudo apt update
sudo apt install dnsutils
```

On newer Ubuntu releases, the package may be provided through `bind9-dnsutils`.

## 10. DNS in DevOps

DNS is an important part of application deployment and infrastructure management.

### 1. Domain Configuration

When deploying an application, DNS records connect the application domain to the appropriate server or service.

For example:

```text
app.example.com → Application Server
```

### 2. Cloud Infrastructure

Cloud platforms provide DNS services to manage domain names and direct users to cloud resources.

For example, AWS Route 53 is a managed DNS service.

### 3. Load Balancing

DNS can return multiple IP addresses or direct clients to different endpoints using supported routing policies.

However, DNS-based traffic distribution is not the same as a traditional load balancer that handles each incoming connection.

### 4. Application Troubleshooting

If a website is unavailable, DNS lookup helps identify whether the domain is resolving correctly.

For example:

- Domain does not resolve – Investigate DNS records or resolver configuration.
- Wrong IP returned – Check DNS record configuration and caching.
- DNS lookup is slow – Investigate resolver response time and network connectivity.

### 5. Internal Service Discovery

In private networks and container environments, DNS can help applications discover other services using their names instead of fixed IP addresses.

## 11. Key Takeaways

- DNS stands for Domain Name System.
- DNS translates domain names into IP addresses.
- DNS follows a hierarchical structure.
- Root, TLD and authoritative servers work together to provide DNS information.
- DNS resolution is the process of finding DNS records.
- Recursive resolvers perform lookups on behalf of clients.
- DNS caching improves lookup performance.
- TTL determines how long DNS information can be cached.
- A, AAAA, CNAME, MX, TXT and NS are common DNS record types.
- Linux commands such as `dig`, `nslookup` and `getent` help investigate DNS resolution.
- DNS is important for web hosting, cloud infrastructure and application deployment.

Understanding DNS fundamentals helps us troubleshoot domain resolution problems and manage applications across networks.
