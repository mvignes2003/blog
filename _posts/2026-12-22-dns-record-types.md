---
layout: post
title: "DNS Records: A, AAAA, CNAME, MX, TXT & NS"
date: 2026-12-22 10:35:00 +0000
categories: [DevOps, Computer Networking]
tags: [networking, dns, dns-records, a-record, cname, mx, txt]
mermaid: true
---

DNS helps applications and users find services using domain names.

But how does DNS know which IP address belongs to a website? How does it know which server handles email? How can a domain be verified by an external service?

This information is stored in **DNS Records**.

DNS records define how a domain name should be resolved and where different services are located.

In this article, we will understand six important DNS record types:

- A Record
- AAAA Record
- CNAME Record
- MX Record
- TXT Record
- NS Record

We will also learn how to inspect these records using Linux commands.

## 1. What are DNS Records?

**DNS Records** are entries stored in DNS that provide information about a domain name and its services.

Each record contains information such as:

- Record name
- Record type
- Record value
- TTL (Time To Live)

Different record types serve different purposes.

For example:

```text
example.com       A       93.184.216.34
example.com       MX      mail.example.com
example.com       TXT     "v=spf1 ..."
```

These records tell DNS systems how to handle different requests for the domain.

## 2. A Record – Domain to IPv4 Address

An **A Record (Address Record)** maps a domain name to an IPv4 address.

It helps browsers and applications find the IPv4 address associated with a domain.

### Example

```text
Domain: example.com
Type:   A
Value:  93.184.216.34
```

When a client requests the A record for `example.com`, DNS can return the configured IPv4 address.

### A Record Structure

```mermaid
flowchart TD
    A["example.com"] --> B["A Record"]
    B --> C["93.184.216.34"]
    C --> D["IPv4 Address"]
```

### Where is an A Record Used?

- Connecting a domain to a web server.
- Pointing a subdomain to an IPv4 address.
- Hosting websites on servers with public IPv4 addresses.
- Configuring application endpoints.

### Example Configuration

| Field | Value |
|---|---|
| Type | A |
| Name | `@` |
| Value | `93.184.216.34` |
| TTL | `3600` |

Here, `@` commonly represents the root domain, such as `example.com`.

## 3. AAAA Record – Domain to IPv6 Address

An **AAAA Record** maps a domain name to an IPv6 address.

It performs a similar purpose to an A record, but it is used for IPv6.

### Example

```text
Domain: example.com
Type:   AAAA
Value:  2606:2800:220:1:248:1893:25c8:1946
```

When a client requests the AAAA record, DNS returns the configured IPv6 address.

### A vs AAAA Record

| Feature | A Record | AAAA Record |
|---|---|---|
| Address Type | IPv4 | IPv6 |
| Address Size | 32 bits | 128 bits |
| Example | `93.184.216.34` | `2606:2800:220:1:248:1893:25c8:1946` |
| Purpose | IPv4 resolution | IPv6 resolution |

### Where is an AAAA Record Used?

- Websites supporting IPv6.
- Cloud applications with IPv6 connectivity.
- Services accessible through IPv6 networks.
- Modern network infrastructure.

**Important:** Adding an AAAA record does not automatically enable IPv6 on a server. The server and network must also be configured to support IPv6.

## 4. CNAME Record – Domain Alias

A **CNAME (Canonical Name) Record** creates an alias from one domain name to another domain name.

Instead of directly storing an IP address, it points one hostname to another hostname.

### Example

```text
www.example.com → example.com
```

Suppose:

```text
example.com      A       93.184.216.34
www.example.com  CNAME   example.com
```

When a client looks up `www.example.com`, DNS follows the alias to find the final address.

### CNAME Structure

```mermaid
flowchart TD
    A["www.example.com"] --> B["CNAME"]
    B --> C["example.com"]
    C --> D["A Record"]
    D --> E["93.184.216.34"]
```

### Where is a CNAME Record Used?

- Creating a `www` alias for a root domain.
- Pointing a subdomain to a hosting provider's hostname.
- Connecting a domain to a managed application platform.
- Simplifying domain management.

### Example Configuration

| Field | Value |
|---|---|
| Type | CNAME |
| Name | `www` |
| Value | `example.com` |
| TTL | `3600` |

### Important CNAME Rules

- A CNAME points to another hostname, not directly to an IP address.
- A hostname with a CNAME generally cannot have other ordinary DNS records at the same name.
- A CNAME cannot normally be placed at the zone apex (root domain), because the apex must contain required records such as SOA and NS.
- Some DNS providers support special features such as ALIAS or ANAME to provide similar behavior at the root domain. These are provider-specific features, not standard CNAME records.

## 5. MX Record – Mail Server Configuration

An **MX (Mail Exchange) Record** identifies the mail servers responsible for receiving email for a domain.

When someone sends an email to:

```text
user@example.com
```

The sending mail server uses the MX records of `example.com` to find the destination mail server.

### Example MX Records

```text
example.com   MX   10 mail1.example.com
example.com   MX   20 mail2.example.com
```

Here:

- `10` – Priority of the first mail server.
- `20` – Priority of the second mail server.
- `mail1.example.com` – Preferred mail server.
- `mail2.example.com` – Backup or alternative mail server.

### How MX Priority Works

Lower priority numbers represent higher preference.

```mermaid
flowchart TD
    A["Email for example.com"] --> B["DNS MX Lookup"]
    B --> C["Priority 10: mail1.example.com"]
    B --> D["Priority 20: mail2.example.com"]
    C --> E["Preferred Mail Server"]
    D --> F["Alternative Mail Server"]
```

If the preferred server cannot accept the message, the sending mail server may try another available MX server.

### Where is an MX Record Used?

- Business email hosting.
- Custom domain email services.
- Email delivery infrastructure.
- Configuring services such as Google Workspace or Microsoft 365.

**Important:** MX records point to hostnames, not directly to IP addresses. Those hostnames must have appropriate address records.

## 6. TXT Record – Text Information and Verification

A **TXT (Text) Record** stores text information associated with a domain.

It is commonly used for domain ownership verification and email security configuration.

### Where is a TXT Record Used?

- Domain ownership verification.
- SPF email security.
- DKIM email authentication.
- DMARC email policy.
- Third-party service verification.

### Example 1 – Domain Verification

A service provider may ask you to add a TXT record to prove that you control a domain.

```text
Type:  TXT
Name:  @
Value: google-site-verification=example123
```

The provider checks the DNS record to verify domain ownership.

### Example 2 – SPF Record

**SPF (Sender Policy Framework)** is an email authentication mechanism that helps identify which mail servers are authorized to send email for a domain.

Example:

```text
v=spf1 include:_spf.example.com ~all
```

This is an illustrative SPF value. Actual SPF configuration must match the domain's authorized sending services.

### Example 3 – DMARC Record

**DMARC (Domain-based Message Authentication, Reporting and Conformance)** defines how receiving mail servers should handle messages that fail SPF and DKIM authentication checks.

Example:

```text
v=DMARC1; p=none; rua=mailto:dmarc@example.com
```

Here:

- `v=DMARC1` – DMARC version.
- `p=none` – Monitoring policy.
- `rua` – Address for aggregate reports.

### Example 4 – DKIM

**DKIM (DomainKeys Identified Mail)** uses digital signatures to help receiving mail servers verify that an email is associated with the domain's signing configuration and has not been modified in transit.

The public key used for verification is commonly published in a TXT record under a selector-based hostname.

Example:

```text
selector1._domainkey.example.com
```

The corresponding TXT value contains DKIM public-key information.

**Important:** SPF, DKIM and DMARC are separate email authentication mechanisms. Publishing a TXT record alone does not automatically make email secure; the records and mail-server configuration must work together.

## 7. NS Record – Name Server Configuration

An **NS (Name Server) Record** identifies the authoritative name servers responsible for a DNS domain or zone.

These records tell DNS resolvers which name servers hold the domain's authoritative DNS information.

### Example

```text
example.com   NS   ns1.example-dns.com
example.com   NS   ns2.example-dns.com
```

Here:

- `ns1.example-dns.com` – First authoritative name server.
- `ns2.example-dns.com` – Second authoritative name server.

### How NS Records Are Used

When a domain is registered, its DNS delegation is configured to point to the appropriate authoritative name servers.

For example, if a domain uses a managed DNS provider, the registrar's nameserver settings must be configured with the provider's assigned name servers.

### NS Record Structure

```mermaid
flowchart TD
    A["example.com"] --> B["NS Records"]
    B --> C["ns1.example-dns.com"]
    B --> D["ns2.example-dns.com"]
    C --> E["Authoritative DNS Information"]
    D --> E
```

**Important:** NS records at the zone apex and delegation records maintained by the parent zone work together to establish DNS authority.

## 8. DNS Record Structure – Name, Type, Value & TTL

DNS records contain different fields that describe the stored information.

Let's understand the common fields.

| Field | Meaning |
|---|---|
| Name | Domain or hostname associated with the record |
| Type | Type of DNS record |
| Value | Information stored in the record |
| TTL | How long the record may be cached |

### Example

```text
Name:   www.example.com
Type:   A
Value:  93.184.216.34
TTL:    3600
```

Here:

- Name identifies the hostname.
- Type specifies an A record.
- Value contains the IPv4 address.
- TTL indicates a cache lifetime of 3600 seconds.

## 9. Practical DNS Lookup Using dig

The Linux `dig` command helps inspect DNS records.

Let's check different record types.

### 1. Check A Record

```bash
dig example.com A
```

Displays the IPv4 address records for the domain.

### 2. Check AAAA Record

```bash
dig example.com AAAA
```

Displays the IPv6 address records.

### 3. Check CNAME Record

```bash
dig www.example.com CNAME
```

Displays the CNAME record if the hostname is configured as an alias.

### 4. Check MX Record

```bash
dig example.com MX
```

Displays the mail servers configured for the domain.

### 5. Check TXT Record

```bash
dig example.com TXT
```

Displays the TXT records associated with the domain.

### 6. Check NS Record

```bash
dig example.com NS
```

Displays the name servers associated with the domain.

### 7. Display a Short Answer

```bash
dig example.com A +short
```

Displays only the answer values, making the output easier to read.

**Example Output:**

```text
93.184.216.34
```

### 8. Check DNS Records Using nslookup

```bash
nslookup -type=MX example.com
```

Queries the MX records of the domain.

**Note:** The example domains and values in this article are for learning. Actual DNS responses depend on the domain's current configuration.

## 10. DNS Records in Domain Hosting and DevOps

DNS records are important when connecting domains to applications and infrastructure.

### 1. Connecting a Domain to a Web Server

An A record can point a domain to a server's public IPv4 address.

```text
example.com → Server IPv4
```

### 2. Connecting a Domain to a Hosting Platform

A CNAME record can point a subdomain to a hostname provided by a hosting platform.

```text
app.example.com → hosting-provider.example.net
```

The exact target must be obtained from the hosting provider.

### 3. Configuring Business Email

MX records identify the mail servers that receive email for a domain.

TXT records can support email authentication using SPF, DKIM and DMARC.

### 4. Managing Cloud Infrastructure

Cloud DNS services allow administrators to create and manage DNS records for applications and infrastructure.

For example, AWS Route 53 supports DNS record management for hosted domains.

### 5. Troubleshooting Domain Configuration

When a website or email service does not work, checking DNS records helps identify configuration problems.

For example:

- Incorrect A record – Website may point to the wrong IPv4 address.
- Incorrect AAAA record – IPv6 connections may fail.
- Incorrect CNAME – Alias may point to the wrong hostname.
- Incorrect MX record – Incoming email delivery may fail.
- Incorrect NS configuration – DNS authority may be unavailable or point to the wrong provider.
- Incorrect TXT record – Domain verification or email authentication may fail.

## 11. Common DNS Configuration Mistakes

When configuring DNS records, some common mistakes can cause website or email problems.

### 1. Incorrect IP Address

Adding the wrong IP address to an A record can direct users to the wrong server.

### 2. Incorrect CNAME Target

A CNAME pointing to an invalid or incorrect hostname can cause resolution problems.

### 3. Wrong MX Priority

Incorrect MX priorities may cause mail servers to use an unintended destination.

### 4. Missing TXT Records

Missing or incorrect TXT records can prevent domain verification and affect email authentication.

### 5. Incorrect Name Server Configuration

If the registrar's delegation does not point to the intended DNS provider, the records configured in that provider may not be used by public resolvers.

### 6. DNS Cache and TTL Issues

Old DNS information may remain cached until its TTL expires.

When changing DNS records, remember that updates may not appear everywhere immediately.

## 12. Key Takeaways

- DNS records store information about domains and their services.
- A records map domain names to IPv4 addresses.
- AAAA records map domain names to IPv6 addresses.
- CNAME records create aliases between hostnames.
- MX records identify mail servers.
- TXT records support domain verification and email authentication.
- NS records identify authoritative name servers.
- TTL controls how long DNS information may be cached.
- The `dig` command helps inspect different DNS record types.
- Correct DNS configuration is important for websites, email services and cloud applications.

Understanding DNS records helps DevOps engineers connect domains to applications, configure email services and troubleshoot domain-related problems.
