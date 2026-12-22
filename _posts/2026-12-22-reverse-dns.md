---
layout: post
title: "Reverse DNS"
date: 2026-12-22 10:40:00 +0000
categories: [DevOps, Computer Networking]
tags: [networking, dns, reverse-dns, ptr-record]
mermaid: true
---

## 1. What is Reverse DNS?

**Reverse DNS (rDNS)** is a process used to find the hostname associated with an IP address.

In normal DNS lookup, we provide a domain name and get its IP address.

In Reverse DNS, we provide an IP address and try to find its associated hostname.

For example:

- Forward DNS: `example.com` → IP address
- Reverse DNS: IP address → hostname

Reverse DNS is mainly used in email delivery, server administration, network troubleshooting, and security monitoring.

## 2. Forward DNS vs Reverse DNS

Both perform different types of DNS lookups.

| Feature | Forward DNS | Reverse DNS |
|---|---|---|
| Input | Domain name | IP address |
| Output | IP address | Hostname |
| Main record | A / AAAA | PTR |
| Purpose | Find the IP of a domain | Find the hostname of an IP |

### Simple Example

```text
Forward DNS:

example.com
     |
     v
DNS Lookup
     |
     v
93.184.216.34


Reverse DNS:

93.184.216.34
     |
     v
DNS Lookup
     |
     v
example.com
```

**Important:** Reverse DNS is not automatically available for every IP address. The IP address owner or network provider must configure the appropriate reverse DNS record.

## 3. What is a PTR Record?

A **PTR (Pointer) Record** is a DNS record used for reverse DNS lookups.

It maps an IP address to a hostname.

Example:

```text
IP Address: 192.0.2.25

PTR Record:
192.0.2.25 → server.example.com
```

When a reverse DNS lookup is performed for `192.0.2.25`, the DNS system checks the corresponding reverse DNS record and may return:

```text
server.example.com
```

### A Record vs PTR Record

| Record | Purpose | Example |
|---|---|---|
| A | Hostname to IPv4 | server.example.com → 192.0.2.25 |
| AAAA | Hostname to IPv6 | server.example.com → IPv6 address |
| PTR | IP address to hostname | 192.0.2.25 → server.example.com |

A PTR record does not automatically create an A or AAAA record. Both directions must be configured separately if you want both lookups to work.

## 4. How Reverse DNS Lookup Works

Reverse DNS uses a special DNS naming system to look up PTR records.

The process:

1. A user or application provides an IP address.
2. The system converts the IP address into a reverse DNS query name.
3. A DNS resolver looks up the corresponding PTR record.
4. If a PTR record exists, the hostname is returned.
5. If no record exists, the lookup may return an error such as NXDOMAIN.

### Reverse DNS Lookup Flow

```mermaid
flowchart TD
    A["IP Address<br/>192.0.2.25"] --> B["Reverse DNS Query"]
    B --> C["DNS Resolver"]
    C --> D["PTR Record Lookup"]
    D --> E{"PTR Record Exists?"}
    E -->|Yes| F["Return Hostname<br/>server.example.com"]
    E -->|No| G["No PTR Record Found"]
```

The lookup depends on the reverse DNS zone being configured correctly by the organization or provider responsible for the IP address.

## 5. IPv4 Reverse DNS – in-addr.arpa

IPv4 reverse DNS uses the special DNS domain:

```text
in-addr.arpa
```

To create a reverse DNS query name, the four IPv4 address sections are written in reverse order.

### Example

Original IP address:

```text
192.0.2.25
```

Reverse DNS query name:

```text
25.2.0.192.in-addr.arpa
```

The DNS system uses this name to find the PTR record associated with the IP address.

### Understanding the Conversion

```text
Original IPv4:

192 . 0 . 2 . 25

Reverse the sections:

25 . 2 . 0 . 192

Add in-addr.arpa:

25.2.0.192.in-addr.arpa
```

This is how IPv4 addresses are represented in reverse DNS queries.

## 6. IPv6 Reverse DNS – ip6.arpa

IPv6 uses a different reverse DNS domain:

```text
ip6.arpa
```

Unlike IPv4, IPv6 reverse DNS uses individual hexadecimal digits, called **nibbles**.

A nibble represents 4 bits, or one hexadecimal digit.

For IPv6 reverse DNS:

1. Expand the IPv6 address into its full form.
2. Remove the colon separators.
3. Reverse the order of all hexadecimal digits.
4. Place a dot between each digit.
5. Add `ip6.arpa` at the end.

For example, the IPv6 address:

```text
2001:db8::1
```

Is expanded to:

```text
2001:0db8:0000:0000:
0000:0000:0000:0001
```

The reversed hexadecimal digits form the reverse DNS query name.

You do not need to create this long name manually. DNS tools can perform the conversion automatically.

## 7. Reverse DNS Lookup Using Linux Commands

Linux provides several commands to perform reverse DNS lookups.

### 7.1 Using dig

`dig` is a DNS lookup tool that supports reverse DNS queries.

```bash
dig -x 192.0.2.25
```

The `-x` option tells `dig` to perform a reverse DNS lookup.

To display a shorter result:

```bash
dig -x 192.0.2.25 +short
```

You can also perform a reverse lookup for an IPv6 address:

```bash
dig -x 2001:db8::1
```

### 7.2 Using nslookup

`nslookup` can also perform reverse DNS lookups.

```bash
nslookup 192.0.2.25
```

It displays the DNS server used and the lookup result, if available.

### 7.3 Using host

The `host` command provides another simple way to perform reverse DNS lookups.

```bash
host 192.0.2.25
```

It attempts to find the hostname associated with the given IP address.

**Note:** The addresses used above are documentation examples. They are not expected to have publicly configured PTR records, so a real lookup may return no result.

## 8. Reverse DNS in Email Delivery

Reverse DNS is particularly important in email server administration.

When an email server sends an email, the receiving mail server may check the sender's public IP address and its PTR record.

For example:

```text
Sending Mail Server
        |
        v
Public IP Address
        |
        v
Reverse DNS Lookup
        |
        v
PTR Record
        |
        v
mail.example.com
```

A properly configured PTR record helps identify the sending mail server.

Some receiving mail servers use reverse DNS checks as one signal when evaluating incoming email.

### Forward-Confirmed Reverse DNS (FCrDNS)

Some mail systems perform an additional check called **Forward-Confirmed Reverse DNS**.

It involves two steps:

1. Reverse lookup the IP address to get a hostname.
2. Perform a forward lookup of that hostname and check whether it returns the original IP address.

Example:

```text
IP Address:
203.0.113.25

Reverse DNS:
203.0.113.25 → mail.example.com

Forward DNS:
mail.example.com → 203.0.113.25
```

If both lookups match, the reverse and forward DNS records are consistent.

This is useful for email server reputation checks, but it does not independently prove that a server or sender is trustworthy.

## 9. Reverse DNS in Server Management & DevOps

Reverse DNS is useful in several infrastructure-related activities.

**1. Email Server Configuration**

Helps identify mail servers and supports email deliverability checks.

**2. Server Identification**

Administrators can use reverse DNS to identify hostnames associated with public IP addresses.

**3. Network Troubleshooting**

It can help investigate unknown IP addresses appearing in network logs.

**4. Security Monitoring**

Security teams may use reverse DNS information as one additional source of context when investigating network connections.

**5. Cloud Infrastructure**

Cloud providers may allow customers to configure PTR records for eligible public IP addresses. The exact process depends on the provider and IP address type.

## 10. Common Reverse DNS Problems

Some common problems include:

| Problem | Possible Reason |
|---|---|
| No hostname returned | PTR record is not configured |
| NXDOMAIN response | Reverse DNS name does not exist |
| Incorrect hostname | PTR record contains an outdated or incorrect value |
| Email delivery issues | Missing or inconsistent reverse DNS configuration |
| Forward and reverse lookup mismatch | PTR hostname does not resolve back to the original IP |

### Important Points

- PTR records are managed by the organization or provider responsible for the IP address range.
- Adding an A record in your normal domain DNS settings does not automatically create a PTR record.
- A PTR record does not guarantee that the returned hostname is genuine or trustworthy.
- DNS caching and TTL values can affect how quickly changes become visible.

## 11. Key Takeaways

- Reverse DNS finds a hostname associated with an IP address.
- PTR records are used for reverse DNS lookups.
- IPv4 reverse DNS uses `in-addr.arpa`.
- IPv6 reverse DNS uses `ip6.arpa`.
- Linux tools such as `dig`, `nslookup`, and `host` can perform reverse lookups.
- Reverse DNS is useful in email delivery, server administration, and network troubleshooting.
- Forward-confirmed reverse DNS checks whether forward and reverse DNS records match.
