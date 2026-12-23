---
layout: post
title: "Troubleshooting DNS, Ports & Connectivity"
date: 2026-12-23 10:40:00 +0000
categories: [DevOps, Computer Networking]
tags: [networking, troubleshooting, dns, ports, connectivity, network-debugging]
mermaid: true
---

## 1. Understanding DNS, Port & Connectivity Problems

In a network, applications depend on multiple components to communicate successfully.

For example, when a user opens a website, several things must work correctly:

1. The domain name must resolve to an IP address.
2. The client must reach the destination server.
3. The required port must be accessible.
4. The application must be running and accepting connections.
5. The server must return a valid response.

A problem in any one of these areas can prevent users from accessing an application.

### Common Network Problems

| Problem | Possible Reason |
|---|---|
| Website domain cannot be resolved | DNS configuration problem |
| Server cannot be reached | Routing or connectivity problem |
| Connection refused | Service is not listening or actively rejecting connections |
| Connection timeout | Firewall or network path problem |
| Application returns an error | Application or backend problem |
| Only some users experience problems | DNS caching, routing, or regional connectivity issue |

Understanding where communication fails is the first step in troubleshooting.

## 2. Troubleshooting DNS Resolution Failures

DNS converts domain names into IP addresses.

When DNS resolution fails, users may be unable to access an application using its domain name even when the server itself is running.

### Common DNS Problems

- Incorrect DNS records.
- Missing A or AAAA records.
- Incorrect nameserver configuration.
- DNS server unavailable.
- Outdated cached DNS information.
- DNS propagation or delegation problems.

### Step 1: Check Domain Resolution

```bash
dig example.com A
```

Check whether the DNS server returns the expected IPv4 address.

### Step 2: Compare Different DNS Resolvers

```bash
dig @1.1.1.1 example.com A
```

```bash
dig @8.8.8.8 example.com A
```

If different resolvers return different answers, investigate DNS caching, record updates, or DNS configuration.

### Step 3: Check the Authoritative Nameservers

```bash
dig example.com NS
```

This displays the domain's nameserver records.

If the domain uses incorrect or unavailable nameservers, DNS resolution may fail.

### Step 4: Check the DNS Response Status

Important response statuses include:

| Status | Possible Interpretation |
|---|---|
| NOERROR | Query completed without a DNS error |
| NXDOMAIN | Requested domain name does not exist according to the responding DNS server |
| SERVFAIL | DNS server failed to complete the query |
| REFUSED | DNS server refused the query |

### Example: Website Works with IP but Not Domain

Suppose the website is accessible through its IP address but not through its domain name.

This may indicate a DNS problem.

Investigate:

1. Whether the domain has the correct A or AAAA record.
2. Whether the authoritative nameservers are configured correctly.
3. Whether the local DNS resolver has stale information.
4. Whether the DNS server is reachable.

**Important:** Accessing a website directly through its IP address is not always a valid test because HTTPS certificates and virtual hosting may require the correct hostname.

## 3. Troubleshooting Port Connectivity

A server can be reachable through its IP address while a particular application port remains inaccessible.

For example:

- SSH commonly uses port 22.
- HTTP commonly uses port 80.
- HTTPS commonly uses port 443.
- MySQL commonly uses port 3306.
- PostgreSQL commonly uses port 5432.

A port must be available and accessible for the intended application communication.

### Common Port Problems

- Application is not running.
- Application listens on a different port.
- Firewall blocks incoming traffic.
- Cloud security rules deny access.
- Application listens only on localhost.
- Another application is already using the required port.

### Step 1: Test a Remote TCP Port

```bash
nc -zv 192.168.1.100 22
```

Here:

- `nc`: Netcat utility.
- `-z`: Checks a port without sending application data.
- `-v`: Displays detailed connection information.
- `192.168.1.100`: Example destination server.
- `22`: Destination port.

Example successful output:

```text
Connection to 192.168.1.100 22 port [tcp/ssh] succeeded!
```

The output is illustrative.

### Step 2: Check the Application's Listening Address

An application listening on `127.0.0.1` accepts connections through the local loopback interface.

It may not accept connections from other machines.

For example:

```text
127.0.0.1:8080
```

This listens only on localhost.

Whereas:

```text
0.0.0.0:8080
```

This listens on all IPv4 interfaces, subject to firewall and network configuration.

For IPv6, an application may listen on:

```text
[::]:8080
```

The exact IPv4 and IPv6 behavior depends on the application's socket configuration and operating system.

### Step 3: Check Firewall Rules

Even if an application is listening, firewall rules may prevent remote access.

On Ubuntu, check UFW:

```bash
sudo ufw status verbose
```

If the required port is blocked, review the firewall configuration and allow only the necessary traffic.

For example, to allow HTTPS:

```bash
sudo ufw allow 443/tcp
```

Do not open ports unnecessarily. Restrict access to trusted source addresses whenever possible.

### Step 4: Check Cloud Firewall Rules

In cloud environments such as AWS, network access may also depend on cloud firewall configurations.

For an EC2 instance, check:

- Security Group inbound rules.
- Network ACL rules.
- Instance subnet and route configuration.
- Public or private IP addressing.
- Application listening address.

A locally running application does not automatically become accessible from the internet.

## 4. Connection Refused vs Connection Timeout

These two errors indicate different connection problems.

### Connection Refused

Example:

```text
nc: connect to 192.168.1.100 port 8080 (tcp) failed: Connection refused
```

This generally means the connection attempt received an active rejection.

Possible reasons:

- No application is listening on that port.
- Application is listening on another port.
- A firewall or network device actively rejects the connection.
- The application is bound only to a different interface.

### Connection Timeout

Example:

```text
nc: connect to 192.168.1.100 port 8080 (tcp) timed out
```

This means the connection attempt did not receive a response within the timeout period.

Possible reasons:

- Firewall silently drops packets.
- Incorrect routing.
- Destination server is unreachable.
- Network device is not forwarding traffic.
- Server is not responding.

### Comparison

| Connection Refused | Connection Timeout |
|---|---|
| Connection is actively rejected | No response arrives in time |
| Often caused by no listening service | Often caused by filtering or network path issues |
| Rejection may come from the destination or a network device | Packets may be dropped or replies may be lost |
| Investigate service and rejection rules | Investigate routing, firewall and connectivity |

The error alone does not always identify the exact cause. Further investigation is required.

## 5. Troubleshooting Application Connectivity

Sometimes DNS and network connectivity work correctly, but the application is still unavailable.

This can happen when the application process, reverse proxy, database, or another dependency has a problem.

### Example: Web Application Is Not Accessible

Consider this application architecture:

```mermaid
flowchart TD
    A[User Browser] --> B[DNS Resolution]
    B --> C[Server IP Address]
    C --> D[Firewall and Port]
    D --> E[Web Server or Reverse Proxy]
    E --> F[Application]
    F --> G[Database]
```

Every component must work correctly for the application to serve requests.

### Common Application-Level Problems

**1. Web Server Is Not Running**

The web server may have stopped unexpectedly.

Check its service status:

```bash
sudo systemctl status nginx
```

**2. Application Is Not Responding**

The application may be running but unable to process requests.

Possible reasons:

- High CPU or memory usage.
- Application errors.
- Missing configuration.
- Dependency failures.

Check application logs to identify the underlying error.

**3. Database Connection Failure**

The application may be unable to connect to its database.

Possible reasons:

- Incorrect database credentials.
- Database service unavailable.
- Database port blocked.
- Incorrect database hostname.
- Network connectivity problem between application and database.

**4. Reverse Proxy Error**

A reverse proxy may return errors when it cannot communicate with the backend application.

For example:

- `502 Bad Gateway`: Invalid or unsuccessful upstream response.
- `504 Gateway Timeout`: Upstream response was not received in time.

Check reverse proxy logs and backend application status.

## 6. End-to-End Network Troubleshooting Flow

Instead of randomly changing network settings, follow a structured troubleshooting process.

```mermaid
flowchart TD
    A[Application Not Accessible] --> B{DNS Resolves Correctly?}
    B -->|No| C[Investigate DNS Configuration]
    B -->|Yes| D{Server Reachable?}
    D -->|No| E[Check Routing and Connectivity]
    D -->|Yes| F{Required Port Accessible?}
    F -->|No| G[Check Firewall and Listening Service]
    F -->|Yes| H{Application Responding?}
    H -->|No| I[Check Application and Backend Logs]
    H -->|Yes| J[Check Application Functionality]
    C --> K[Verify the Fix]
    E --> K
    G --> K
    I --> K
    J --> K
```

### Recommended Troubleshooting Order

1. Identify the exact error reported by the user.
2. Check whether DNS returns the expected address.
3. Verify that the destination server is reachable.
4. Test the required application port.
5. Inspect firewall and routing configuration.
6. Check whether the application is running.
7. Investigate application and backend logs.
8. Test the application again after applying a fix.

This approach helps narrow down the problem without changing unrelated configurations.

## 7. Real-World Server Troubleshooting Scenarios

### Scenario 1: Website Works Locally but Not from Another Computer

**Problem:**

An application works when accessed directly on the server but cannot be accessed from another computer.

**Possible causes:**

- Application listens only on `127.0.0.1`.
- Firewall blocks the application port.
- Incorrect server IP address.
- Network routing problem.

**Investigation:**

1. Check the application's listening address.
2. Verify the server's IP configuration.
3. Inspect firewall rules.
4. Test the port from another machine.
5. Verify the network path.

**Possible solution:**

Configure the application to listen on the appropriate network interface and allow the required traffic through the firewall.

### Scenario 2: Website Works Using One DNS Resolver but Not Another

**Problem:**

A domain resolves correctly through one DNS resolver but returns an unexpected result through another.

**Possible causes:**

- DNS cache contains an older record.
- DNS records were recently updated.
- Different resolvers have not refreshed their cached information.
- Authoritative DNS configuration is incorrect.

**Investigation:**

1. Compare DNS answers.
2. Check TTL values.
3. Verify authoritative nameservers.
4. Confirm the records at the DNS provider.

**Possible solution:**

Correct the authoritative DNS configuration and allow caches to refresh according to their TTL values.

### Scenario 3: Application Returns 502 Bad Gateway

**Problem:**

Users can reach the web server, but the application returns a 502 error.

**Possible causes:**

- Backend application is stopped.
- Reverse proxy uses the wrong backend address.
- Backend port is incorrect.
- Backend connection is being rejected.
- Application process has crashed.

**Investigation:**

1. Check the reverse proxy service.
2. Inspect the reverse proxy error logs.
3. Verify the backend application's status.
4. Confirm the configured backend address and port.
5. Test communication between the proxy and backend.

**Possible solution:**

Restore the backend service or correct the reverse proxy configuration.

### Scenario 4: Application Is Accessible from the Server but Not from the Internet

**Problem:**

The application works inside the server but external users cannot access it.

**Possible causes:**

- No public IP address.
- Cloud Security Group blocks incoming traffic.
- Network ACL blocks communication.
- Missing internet routing.
- Incorrect DNS record.
- Application listens only on localhost.

**Investigation:**

1. Verify public IP configuration.
2. Check cloud firewall rules.
3. Inspect subnet routing.
4. Verify application listening address.
5. Check DNS records.

**Possible solution:**

Correct the network configuration and permit only the necessary inbound traffic.

## 8. Common Mistakes & Best Practices

### Common Mistakes

| Mistake | Why It Is a Problem |
|---|---|
| Assuming every issue is DNS-related | Problems may exist at other network layers |
| Opening every firewall port | Creates unnecessary security risks |
| Restarting services without investigation | May hide the actual cause |
| Ignoring application logs | Important errors may be missed |
| Assuming a listening port is publicly accessible | Firewall and routing rules may still block access |
| Testing only from the server | Local success does not prove remote connectivity |

### Best Practices

- Troubleshoot one layer at a time.
- Understand the exact error before making changes.
- Check DNS, network, port, and application separately.
- Review server and application logs.
- Make one configuration change at a time.
- Keep firewall rules restrictive.
- Document the problem, investigation, and solution.
- Verify that the application works from the user's network after fixing the issue.

## 9. Key Takeaways

- DNS troubleshooting helps identify domain resolution problems.
- Port troubleshooting verifies whether applications can accept network connections.
- Connection refused and connection timeout indicate different failure conditions.
- Firewall and routing configurations can affect application accessibility.
- Application errors may originate from web servers, reverse proxies, backend services, or databases.
- A structured troubleshooting process makes network debugging easier.
- Network troubleshooting is an important skill for Linux administrators and DevOps engineers.
