---
layout: post
title: "Advanced Network Troubleshooting: curl, wget, dig & tcpdump"
date: 2026-12-23 10:35:00 +0000
categories: [DevOps, Computer Networking]
tags: [networking, troubleshooting, curl, wget, dig, tcpdump, packet-capture]
mermaid: true
---

## 1. curl – Test HTTP and HTTPS Requests

`curl` is a command-line tool used to transfer data between a client and a server.

It supports protocols such as HTTP, HTTPS, FTP, and SFTP.

Network administrators and DevOps engineers commonly use `curl` to test websites, APIs, and server responses.

### Basic Syntax

```bash
curl URL
```

### Example 1: Access a Website

```bash
curl https://example.com
```

This sends an HTTP request to the website and displays the response body in the terminal.

### Example 2: Display HTTP Response Headers

```bash
curl -I https://example.com
```

The `-I` option requests response headers without downloading the normal response body.

Example output:

```text
HTTP/2 200
content-type: text/html
server: example-server
```

The output is illustrative. Actual headers depend on the server.

**Understanding the output:**

- `HTTP/2`: HTTP protocol version used.
- `200`: Successful HTTP response.
- `content-type`: Type of returned content.
- `server`: Server identification header, if provided.

### Example 3: Display Detailed Connection Information

```bash
curl -v https://example.com
```

The `-v` option enables verbose output.

It helps inspect:

- DNS resolution details.
- Connection establishment.
- TLS handshake information.
- HTTP request headers.
- HTTP response headers.

### Example 4: Check Only the HTTP Status Code

```bash
curl -s -o /dev/null -w "%{http_code}\n" https://example.com
```

Example output:

```text
200
```

Here:

- `-s`: Silent mode.
- `-o /dev/null`: Discards the response body.
- `-w`: Prints selected transfer information.
- `%{http_code}`: Displays the HTTP status code.

### Example 5: Send a GET Request to an API

```bash
curl https://api.example.com/users
```

This sends a GET request to the API endpoint.

### Example 6: Send a POST Request

```bash
curl -X POST https://api.example.com/users \
  -H "Content-Type: application/json" \
  -d '{"name":"Vignesh"}'
```

Here:

- `-X POST`: Specifies the HTTP method.
- `-H`: Adds an HTTP header.
- `-d`: Sends request data.

This is an illustrative API request. The actual endpoint must support POST and the required request format.

### When to Use curl

- Check whether a website responds.
- Test REST API endpoints.
- Inspect HTTP response headers.
- Investigate TLS and connection problems.
- Verify HTTP status codes.

## 2. wget – Download Files and Test Web Access

`wget` is a command-line utility used to download files from web servers.

It supports HTTP, HTTPS, and FTP.

It is useful when downloading packages, scripts, and other files from remote servers.

### Basic Syntax

```bash
wget URL
```

### Example 1: Download a File

```bash
wget https://example.com/sample.zip
```

This downloads the file and saves it in the current directory using its remote filename when available.

### Example 2: Save with a Different Filename

```bash
wget -O download.zip https://example.com/sample.zip
```

The `-O` option specifies the local output filename.

### Example 3: Download in the Background

```bash
wget -b https://example.com/sample.zip
```

The `-b` option runs the download in the background.

### Example 4: Continue an Interrupted Download

```bash
wget -c https://example.com/sample.zip
```

The `-c` option attempts to continue a partially downloaded file when the server supports resuming.

### Example 5: Display Response Information Without Saving the File

```bash
wget --spider https://example.com
```

The `--spider` option checks whether a remote resource appears to be accessible without downloading its contents.

### curl vs wget

| Feature | curl | wget |
|---|---|---|
| Main Purpose | Data transfer and API testing | File downloading |
| HTTP Methods | Supports GET, POST, PUT, DELETE, etc. | Primarily used for retrieval |
| Response Headers | Easy to inspect | Available through server response output |
| Download Resume | Supported | Supported |
| API Testing | Commonly used | Less commonly used |
| Output | Flexible response handling | Saves downloaded files by default |

Both tools are useful for diagnosing web connectivity and retrieving remote resources.

## 3. dig – Detailed DNS Queries

`dig` stands for **Domain Information Groper**.

It is a command-line tool used to query DNS servers and retrieve detailed DNS information.

It is especially useful when investigating domain resolution problems.

### Install dig

On Ubuntu:

```bash
sudo apt update
sudo apt install dnsutils
```

### Basic Syntax

```bash
dig domain_name
```

### Example 1: Query a Domain

```bash
dig example.com
```

This performs a DNS lookup and displays detailed information about the response.

Example output:

```text
;; ->>HEADER<<- opcode: QUERY, status: NOERROR

;; QUESTION SECTION:
;example.com.             IN      A

;; ANSWER SECTION:
example.com.      3600    IN      A       93.184.216.34

;; Query time: 20 msec
;; SERVER: 127.0.0.53#53
;; WHEN: ...
;; MSG SIZE  rcvd: 56
```

The IP address and response details are illustrative.

**Understanding important fields:**

- `status`: Result of the DNS query.
- `QUESTION SECTION`: The DNS question being asked.
- `ANSWER SECTION`: Returned DNS records.
- `3600`: TTL in seconds.
- `IN`: Internet DNS class.
- `A`: IPv4 address record.
- `Query time`: Time taken to receive the response.
- `SERVER`: DNS resolver that answered the query.

Common DNS response statuses:

| Status | Meaning |
|---|---|
| NOERROR | Query completed without a DNS error |
| NXDOMAIN | Requested domain name does not exist |
| SERVFAIL | DNS server failed to complete the query |
| REFUSED | DNS server refused the query |

`NOERROR` does not necessarily mean that an answer record exists. A valid response can contain no requested record.

## 4. DNS Record Lookup Using dig

`dig` supports different DNS record queries.

### 4.1 Query A Record

```bash
dig example.com A
```

Returns the IPv4 address record, if available.

### 4.2 Query AAAA Record

```bash
dig example.com AAAA
```

Returns the IPv6 address record, if available.

### 4.3 Query MX Record

```bash
dig example.com MX
```

Displays mail server information.

### 4.4 Query NS Record

```bash
dig example.com NS
```

Displays authoritative name server information.

### 4.5 Query TXT Record

```bash
dig example.com TXT
```

Displays TXT records, which may contain domain verification and email-related information.

### 4.6 Display Only the Answer

```bash
dig example.com A +short
```

This displays a shorter result containing the answer values.

### 4.7 Query a Specific DNS Server

```bash
dig @8.8.8.8 example.com
```

This sends the DNS query to Google's public DNS resolver.

### 4.8 Use TCP for a DNS Query

```bash
dig +tcp example.com
```

This forces the DNS query to use TCP instead of the usual UDP transport.

### When to Use dig

- Investigate DNS resolution failures.
- Verify DNS record configuration.
- Check which DNS server responds.
- Compare responses from different resolvers.
- Inspect DNS response status and query time.

## 5. tcpdump – Capture and Inspect Network Packets

`tcpdump` is a command-line packet analysis tool used to capture and inspect network traffic.

A packet capture allows administrators to examine communication between devices.

It is useful for investigating:

- DNS requests and responses.
- TCP connections.
- HTTP traffic.
- Packet loss and retransmissions.
- Unexpected network communication.

### Install tcpdump

On Ubuntu:

```bash
sudo apt update
sudo apt install tcpdump
```

### 5.1 List Available Network Interfaces

```bash
sudo tcpdump -D
```

This displays interfaces available for packet capture.

Example output:

```text
1. enp0s3
2. any
3. lo
```

The available interfaces depend on the system.

### 5.2 Capture Traffic on an Interface

```bash
sudo tcpdump -i enp0s3
```

Here:

- `sudo`: Runs with the required privileges.
- `tcpdump`: Starts packet capture.
- `-i`: Selects the network interface.
- `enp0s3`: Example interface name.

Press `Ctrl + C` to stop the capture.

### 5.3 Capture Only a Limited Number of Packets

```bash
sudo tcpdump -i enp0s3 -c 10
```

The `-c 10` option stops after capturing ten packets.

### 5.4 Capture DNS Traffic

```bash
sudo tcpdump -i enp0s3 port 53
```

This captures traffic using port 53, commonly used by DNS over UDP and TCP.

### 5.5 Capture HTTPS Traffic

```bash
sudo tcpdump -i enp0s3 tcp port 443
```

This captures TCP traffic using destination or source port 443.

Note that this filter does not capture every possible HTTPS transport. HTTP/3 uses QUIC over UDP, commonly on port 443.

To capture both TCP and UDP traffic on port 443:

```bash
sudo tcpdump -i enp0s3 port 443
```

### 5.6 Capture Traffic Between Two Hosts

```bash
sudo tcpdump -i enp0s3 host 192.168.1.10
```

This captures traffic where the specified IP address is either the source or destination.

### 5.7 Save Packet Capture to a File

```bash
sudo tcpdump -i enp0s3 -w network-capture.pcap
```

The `-w` option saves captured packets in a PCAP file.

PCAP files can be opened using tools such as Wireshark for detailed packet analysis.

### 5.8 Read a Saved Capture File

```bash
tcpdump -r network-capture.pcap
```

The `-r` option reads packets from an existing capture file.

## 6. Understanding tcpdump Output

Consider this illustrative packet capture:

```text
12:30:15.123456 IP 192.168.1.10.51524 > 93.184.216.34.443:
Flags [S], seq 123456, win 64240, length 0
```

Understanding the output:

| Field | Meaning |
|---|---|
| `12:30:15.123456` | Packet capture timestamp |
| `IP` | IPv4 packet |
| `192.168.1.10.51524` | Source IP and port |
| `93.184.216.34.443` | Destination IP and port |
| `Flags [S]` | TCP SYN flag |
| `seq` | TCP sequence number |
| `length 0` | No TCP payload in this packet |

The `[S]` flag indicates a TCP connection initiation request.

Other commonly seen TCP flags include:

- `[S.]` – SYN and ACK.
- `[.]` – ACK.
- `[F.]` – FIN and ACK.
- `[R]` – RST.

### TCP Three-Way Handshake in Packet Capture

```mermaid id="1mx5p2"
sequenceDiagram
    participant C as Client
    participant S as Server
    C->>S: SYN
    S->>C: SYN-ACK
    C->>S: ACK
    Note over C,S: TCP Connection Established
```

By examining these packets, administrators can investigate whether TCP connection establishment is taking place.

## 7. Filtering Network Traffic

`tcpdump` supports filters that help capture only relevant traffic.

Instead of capturing every packet, administrators can narrow down the capture.

### Filter by Host

```bash
sudo tcpdump -i enp0s3 host 192.168.1.10
```

### Filter by Source IP

```bash
sudo tcpdump -i enp0s3 src host 192.168.1.10
```

### Filter by Destination IP

```bash
sudo tcpdump -i enp0s3 dst host 192.168.1.20
```

### Filter by TCP Protocol

```bash
sudo tcpdump -i enp0s3 tcp
```

### Filter by UDP Protocol

```bash
sudo tcpdump -i enp0s3 udp
```

### Filter by Port

```bash
sudo tcpdump -i enp0s3 port 22
```

This captures traffic using port 22, commonly used by SSH.

### Combine Multiple Conditions

```bash
sudo tcpdump -i enp0s3 'tcp and port 443'
```

This captures TCP traffic associated with port 443.

**Important:** Packet captures may contain sensitive information such as IP addresses, hostnames, and application data. Capture only traffic you are authorized to inspect and protect saved capture files.

## 8. Practical Troubleshooting Examples

Let's see how these commands can help investigate real-world problems.

### Scenario 1: Website Is Not Responding

Suppose users cannot access a website.

First, check the HTTP response:

```bash
curl -I https://example.com
```

If the request fails, inspect connection details:

```bash
curl -v https://example.com
```

Next, check DNS resolution:

```bash
dig example.com
```

If DNS is working but the connection still fails, investigate network traffic:

```bash
sudo tcpdump -i enp0s3 'tcp port 443'
```

This helps identify whether connection packets are reaching the server's network interface.

### Scenario 2: API Is Returning an Error

Suppose an application API is returning an HTTP error.

Check the response:

```bash
curl -i https://api.example.com/users
```

The `-i` option displays response headers along with the response body.

Common HTTP status codes:

| Status Code | Meaning |
|---|---|
| 200 | OK |
| 301 | Moved Permanently |
| 400 | Bad Request |
| 401 | Unauthorized |
| 403 | Forbidden |
| 404 | Not Found |
| 500 | Internal Server Error |
| 502 | Bad Gateway |
| 503 | Service Unavailable |
| 504 | Gateway Timeout |

An HTTP error does not automatically indicate a network failure. The application, authentication, reverse proxy, or backend service may be responsible.

### Scenario 3: DNS Is Returning Unexpected Results

Suppose a domain is resolving to an unexpected IP address.

Check the A record:

```bash
dig example.com A
```

Query a different DNS resolver:

```bash
dig @8.8.8.8 example.com A
```

Compare the answers and TTL values.

Different responses may be caused by DNS caching, propagation, split DNS, or different DNS configurations.

### Scenario 4: Investigate an SSH Connection

Suppose an SSH connection is failing.

Capture traffic related to SSH:

```bash
sudo tcpdump -i enp0s3 'tcp port 22'
```

Attempt the SSH connection from the client while the capture is running.

Observe whether:

- SYN packets reach the server.
- The server responds with SYN-ACK.
- The connection is reset.
- No response is received.

These observations help narrow down whether the issue involves network reachability, firewall filtering, or the SSH service.

## 9. Common Errors and Troubleshooting Tips

| Error or Symptom | Possible Reason | What to Check |
|---|---|---|
| `curl: Could not resolve host` | DNS resolution failure | DNS configuration |
| `curl: Connection refused` | Destination rejected the connection | Service and listening port |
| `curl: Connection timed out` | No response within the timeout | Firewall and network path |
| HTTP 404 | Requested resource not found | URL and application routes |
| HTTP 502 | Gateway received an invalid response from upstream | Reverse proxy and backend |
| HTTP 504 | Gateway did not receive a timely upstream response | Backend response time |
| `dig` returns NXDOMAIN | Domain name does not exist according to the responding DNS server | Domain spelling and DNS records |
| `tcpdump: Permission denied` | Insufficient packet capture privileges | Run with appropriate permissions |
| No packets appear in tcpdump | Wrong interface, no matching traffic, or traffic not visible there | Interface and capture filter |

### Important Troubleshooting Tips

1. Verify the destination hostname and IP address.
2. Check DNS records before investigating application routing.
3. Use `curl -v` to inspect HTTP and TLS connection details.
4. Use `dig` to compare DNS responses.
5. Use `tcpdump` to inspect actual network packets.
6. Avoid capturing unnecessary traffic.
7. Check application and server logs when network connectivity is working.

## 10. Key Takeaways

- `curl` is useful for testing HTTP, HTTPS, and API requests.
- `wget` is mainly used to download files from remote servers.
- `dig` provides detailed DNS query information.
- `tcpdump` captures and filters network packets.
- Packet capture helps investigate TCP connections and network communication.
- HTTP status codes help identify web application and server response problems.
- DNS errors, connection errors, and application errors require different troubleshooting approaches.
- These tools are valuable for Linux administration, server operations, and DevOps troubleshooting.
