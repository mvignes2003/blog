---
layout: post
title: "Firewalls, ACLs & Network Security"
date: 2026-12-23 10:20:00 +0000
categories: [DevOps, Computer Networking]
tags: [networking, firewall, acl, network-security, traffic-filtering]
mermaid: true
---

## 1. What is a Firewall?

A **Firewall** is a network security system that monitors and controls incoming and outgoing network traffic based on predefined security rules.

It acts as a security barrier between trusted and untrusted networks or between different parts of an internal network.

A firewall checks network traffic and decides whether to:

- Allow the traffic.
- Block the traffic.
- Reject the connection.
- Log the traffic for monitoring.

### Example

Consider an organization with an internal network connected to the Internet.

A firewall can allow employees to access approved websites while blocking unauthorized incoming connections.

```mermaid
flowchart LR
    A["Internet"] --> B["Firewall"]
    B --> C["Internal Network"]
    B -.-> D["Blocked Traffic"]
```

## 2. Why Are Firewalls Needed?

Firewalls help protect networks, servers, and applications from unauthorized access.

### 1. Prevent Unauthorized Access

Firewalls can block connections from unauthorized sources.

For example, an organization may allow employees to access an internal application but prevent unknown external users from connecting directly.

### 2. Control Network Traffic

Administrators can define which services and applications are allowed to communicate.

For example:

- Allow HTTPS traffic.
- Allow SSH only from approved administrator IP addresses.
- Block unnecessary services.

### 3. Protect Internal Networks

Firewalls help separate internal systems from external networks.

They can also control communication between different internal network segments.

### 4. Monitor Network Activity

Some firewalls maintain logs of allowed and blocked traffic.

Administrators can use these logs to investigate suspicious connections and troubleshoot network problems.

### 5. Support Security Policies

Organizations can create rules based on:

- Source IP address
- Destination IP address
- Port number
- Protocol
- Network interface
- Connection state
- Application or user identity, depending on firewall capabilities

## 3. How Firewalls Work

A firewall examines network traffic and compares it with configured rules.

Each rule defines what traffic should be allowed or blocked.

For example:

| Source | Destination | Port | Action |
|---|---|---|---|
| Admin Network | Server | 22 | Allow |
| Any Network | Web Server | 443 | Allow |
| Any Network | Database Server | 3306 | Deny |
| Any Network | Internal Network | Any | Deny |

The firewall evaluates traffic against its rules and applies the matching policy.

### Basic Traffic Filtering Process

```mermaid
flowchart TD
    A["Network Traffic Arrives"] --> B["Firewall Checks Traffic"]
    B --> C["Compare with Security Rules"]
    C --> D{"Matching Rule?"}
    D -->|Allow| E["Forward Traffic"]
    D -->|Deny| F["Block Traffic"]
    D -->|No Match| G["Apply Default Policy"]
    G --> H["Allow or Deny"]
```

**Important:** Rule evaluation and default behavior depend on the firewall platform and its configuration. Some firewalls use first-match rules, while others use different policy evaluation methods.

## 4. Types of Firewalls

Firewalls are available in different forms depending on where and how they are used.

### 4.1 Packet Filtering Firewall

A packet filtering firewall checks individual packets using information such as:

- Source IP address
- Destination IP address
- Source port
- Destination port
- Protocol

It allows or blocks packets based on configured rules.

It generally does not inspect application content.

### 4.2 Stateful Firewall

A stateful firewall tracks active network connections.

It understands whether a packet belongs to an existing connection.

For example, when an internal computer starts an approved connection to a web server, the firewall can allow the corresponding response traffic based on the connection state.

### 4.3 Proxy Firewall

A proxy firewall acts as an intermediary between a client and a destination server.

Instead of allowing the client to communicate directly with the destination, the proxy receives the request and makes a separate connection on the client's behalf.

It can provide application-level inspection and access control.

### 4.4 Next-Generation Firewall (NGFW)

A **Next-Generation Firewall** combines traditional firewall capabilities with additional security features.

Depending on the product, it may provide:

- Deep packet inspection
- Application awareness
- Intrusion prevention
- URL filtering
- Malware detection
- User-based access policies

### Firewall Type Comparison

| Firewall Type | Main Function |
|---|---|
| Packet Filtering | Filters packets using network and transport information |
| Stateful Firewall | Tracks active connections |
| Proxy Firewall | Acts as an intermediary |
| Next-Generation Firewall | Provides advanced traffic inspection and security features |

## 5. Stateful vs Stateless Firewalls

One important difference between firewalls is whether they track connection states.

### Stateless Firewall

A stateless firewall evaluates each packet independently.

It does not maintain a connection table to track whether packets belong to an established session.

For example, separate rules may be required to allow request traffic and corresponding response traffic.

### Stateful Firewall

A stateful firewall maintains information about active connections.

It can identify packets belonging to an established connection and apply rules based on that state.

### Comparison

| Feature | Stateless Firewall | Stateful Firewall |
|---|---|---|
| Connection Tracking | No | Yes |
| Packet Evaluation | Independently | Uses connection state |
| Rule Management | May require more explicit rules | Can simplify return-traffic handling |
| Resource Usage | Generally lower | Requires connection tracking resources |
| Example | Basic packet filtering | Stateful network firewall |

**Example:** When an internal computer opens an HTTPS connection, a stateful firewall can recognize the returning response packets as part of that established connection.

## 6. Inbound vs Outbound Traffic

Firewall rules commonly control traffic based on its direction.

### Inbound Traffic

Inbound traffic is traffic entering a particular network, server, or interface.

Example:

An external user connects to a company's web server using HTTPS.

```text
External User
      |
      | HTTPS Request
      v
   Firewall
      |
      v
   Web Server
```

An inbound rule can allow HTTPS traffic on TCP port 443.

### Outbound Traffic

Outbound traffic is traffic leaving a particular network, server, or interface.

Example:

An application server connects to an external API.

```text
Application Server
      |
      | HTTPS Request
      v
   Firewall
      |
      v
   External API
```

An outbound rule can allow the server to connect to approved external destinations.

### Comparison

| Feature | Inbound | Outbound |
|---|---|---|
| Direction | Entering a network or system | Leaving a network or system |
| Example | User accessing a web server | Server accessing an external API |
| Common Control | Restrict incoming connections | Restrict outgoing connections |

**Note:** Inbound and outbound are relative to the network or interface being protected. The direction of a packet can appear different when viewed from another device.

## 7. What is an ACL (Access Control List)?

An **ACL (Access Control List)** is a set of rules that determines whether network traffic should be permitted or denied.

Network devices such as routers, switches, and firewalls can use ACLs to control traffic.

ACL rules commonly examine:

- Source IP address
- Destination IP address
- Protocol
- Port number, depending on ACL type
- Traffic direction or interface

### Example

Suppose an organization wants to allow only the administration network to access a server.

| Rule | Source Network | Destination | Action |
|---|---|---|---|
| 1 | 192.168.10.0/24 | Server | Allow |
| 2 | 192.168.20.0/24 | Server | Deny |
| 3 | Any other network | Server | Deny |

These rules control which networks can reach the server.

### ACL Processing

Many ACL implementations evaluate rules in order.

The first matching rule determines the action.

Some devices also apply an implicit deny when no rule matches.

```mermaid
flowchart TD
    A["Traffic Reaches Network Device"] --> B["Check ACL Rules"]
    B --> C{"First Matching Rule"}
    C -->|Permit| D["Allow Traffic"]
    C -->|Deny| E["Block Traffic"]
    C -->|No Match| F["Apply Default ACL Behavior"]
```

**Important:** ACL behavior varies by platform. Rule order and default behavior should always be checked before applying configuration.

## 8. Firewall vs ACL

Firewalls and ACLs both help control network traffic, but they are not exactly the same.

| Feature | Firewall | ACL |
|---|---|---|
| Purpose | Network security and traffic control | Permit or deny traffic using rules |
| Inspection | May support stateful and application-level inspection | Often uses defined packet fields |
| Connection Tracking | Supported by stateful firewalls | Depends on implementation |
| Common Location | Network boundary, server, cloud environment | Router, switch, firewall |
| Capabilities | Can include advanced security features | Usually focused on access rules |

### Simple Difference

- A firewall is a security system that controls and may inspect network traffic.
- An ACL is a list of rules used to permit or deny traffic.

ACLs can be part of a firewall's rule system.

## 9. Allow and Deny Rules

Firewall policies commonly use allow and deny actions.

### Allow Rule

An allow rule permits traffic that matches the defined conditions.

Example:

```text
Source: Any
Destination: Web Server
Protocol: TCP
Port: 443
Action: Allow
```

This allows matching HTTPS connections to the web server.

### Deny Rule

A deny rule blocks traffic that matches the defined conditions.

Example:

```text
Source: Any
Destination: Database Server
Protocol: TCP
Port: 3306
Action: Deny
```

This blocks matching MySQL connections.

### Default Deny Policy

A default deny policy blocks traffic unless it is explicitly allowed.

For example:

```text
Allow HTTPS
Allow approved SSH access
Allow required application traffic
Deny all other incoming traffic
```

This approach follows the security principle of **least privilege**: allow only the access required for a particular purpose.

However, rules must also permit necessary internal communication, response traffic, and operational services.

## 10. Network Security Best Practices

Organizations should follow security practices when configuring firewalls and ACLs.

### 1. Follow Least Privilege

Allow only the traffic required by users, applications, and services.

Avoid opening unnecessary ports.

### 2. Restrict SSH Access

Do not expose administrative access to every external IP address when it can be restricted.

Allow SSH only from trusted administrator networks or approved access systems.

### 3. Protect Database Servers

Database services should not be directly accessible from the public Internet.

Allow access only from authorized application servers and administration systems.

### 4. Review Firewall Rules Regularly

Remove outdated, duplicate, and unnecessary rules.

### 5. Enable Logging

Log important allowed and denied traffic where appropriate.

Review logs to identify unusual activity.

### 6. Separate Network Segments

Use network segmentation to separate production, development, management, and guest environments.

Apply suitable firewall policies between them.

### 7. Keep Firewall Systems Updated

Install security updates and maintain supported firewall software and firmware.

### 8. Test Configuration Changes

Test new firewall rules before applying them to production systems.

Maintain a recovery method in case a rule blocks required access.

## 11. Firewalls in Enterprise and Cloud Networks

Firewalls are used in traditional data centers, enterprise networks, and cloud environments.

### Enterprise Network

An organization may use a firewall to protect its internal network from external threats.

```mermaid
flowchart TD
    A["Internet"] --> B["Enterprise Firewall"]
    B --> C["Internal Network"]
    C --> D["Employee Systems"]
    C --> E["Application Servers"]
    C --> F["Database Servers"]
```

The firewall can apply different access policies to different network segments.

### AWS Cloud Network

AWS provides several services and features for controlling network traffic.

**1. Security Groups**

Security Groups act as virtual firewalls for supported resources such as EC2 instances.

They control inbound and outbound traffic using rules.

Security Groups are stateful.

**2. Network ACLs**

Network ACLs control traffic at the subnet level in a VPC.

They support both allow and deny rules and are stateless.

**3. AWS Network Firewall**

AWS Network Firewall is a managed network firewall service that provides centralized network traffic filtering and inspection capabilities.

### AWS Comparison

| Feature | Security Group | Network ACL |
|---|---|---|
| Applied To | Network interfaces/resources | Subnets |
| Stateful | Yes | No |
| Allow Rules | Yes | Yes |
| Deny Rules | No explicit deny rules | Yes |
| Rule Evaluation | All applicable rules are evaluated | Rules evaluated by number |

**Note:** Security Groups allow return traffic for permitted connections automatically because they are stateful. Network ACLs require appropriate inbound and outbound rules because they are stateless.

## 12. Common Firewall Problems

Incorrect firewall rules can interrupt application and network communication.

| Problem | Possible Reason |
|---|---|
| Website cannot be accessed | HTTPS or HTTP traffic is blocked |
| SSH connection fails | Port 22 is blocked or source IP is not allowed |
| Application cannot connect to database | Database port is blocked |
| API request fails | Outbound traffic is restricted |
| Server cannot download packages | Required outbound access is blocked |
| Users cannot access internal services | Incorrect ACL or firewall rule |
| Traffic is unexpectedly blocked | Rule order or default policy issue |

### Troubleshooting Approach

When investigating a firewall-related issue:

1. Identify the source and destination.
2. Confirm the required protocol and port.
3. Check the firewall rules in both traffic directions.
4. Review ACLs and security policies.
5. Inspect firewall logs for denied connections.
6. Verify that the destination service is running and listening.
7. Test connectivity after making a controlled rule change.

Remember that a failed connection does not always mean the firewall is responsible. Routing, DNS, service configuration, and application errors can also cause connectivity problems.

## 13. Key Takeaways

- A firewall monitors and controls network traffic using security rules.
- Firewalls help prevent unauthorized access.
- Packet filtering, stateful, proxy, and next-generation firewalls provide different capabilities.
- Stateful firewalls track active connections, while stateless firewalls evaluate packets independently.
- Inbound traffic enters a protected network or system; outbound traffic leaves it.
- ACLs use rules to permit or deny traffic.
- Default deny policies help reduce unnecessary access.
- AWS Security Groups and Network ACLs provide different traffic-control mechanisms.
- Proper firewall configuration is important for network security and application availability.
