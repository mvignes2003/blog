---
layout: post
title: "HTTP, HTTPS & TLS"
date: 2026-12-22 10:20:00 +0000
categories: [DevOps, Computer Networking]
tags: [networking, http, https, tls, web-protocols]
mermaid: true
---

When you open a website, your browser communicates with a web server to request information and receive a response.

This communication commonly uses **HTTP (Hypertext Transfer Protocol)** or **HTTPS (Hypertext Transfer Protocol Secure)**.

HTTP defines how requests and responses are exchanged between clients and servers. HTTPS adds encryption and security using TLS.

In this article, we will understand how HTTP works, its methods and status codes, and how HTTPS protects communication.

## 1. What is HTTP?

**HTTP (Hypertext Transfer Protocol)** is an application-layer protocol used for communication between clients and web servers.

It defines how a client requests resources and how a server responds.

A resource can be:

- HTML web pages
- Images
- CSS files
- JavaScript files
- API data
- Documents

### Example

When you visit:

```text
http://example.com
```

Your browser sends an HTTP request to the web server.

The server processes the request and returns an HTTP response.

HTTP follows a request-response communication model.

## 2. How HTTP Request and Response Work

Let's understand how a browser communicates with a web server.

```mermaid
sequenceDiagram
    participant B as Browser
    participant S as Web Server

    B->>S: HTTP Request
    Note over S: Processes the request
    S-->>B: HTTP Response
    Note over B: Displays the received content
```

### Step 1 – Client Sends a Request

The browser sends an HTTP request to the server.

The request contains information such as:

- HTTP method
- Requested URL or path
- HTTP version
- Headers
- Optional request body

### Step 2 – Server Processes the Request

The web server receives the request and processes it.

Depending on the requested resource, it may:

- Return a web page.
- Retrieve information from a database.
- Process submitted data.
- Return an error response.

### Step 3 – Server Sends a Response

The server sends an HTTP response to the browser.

The response contains:

- Status code
- Response headers
- Optional response body

### Step 4 – Browser Displays the Result

The browser processes the response and displays the requested content.

For example, when you open a website, the browser may receive HTML first and then request additional CSS, JavaScript and image files.

## 3. HTTP Request Structure

An HTTP request contains different parts that help the server understand what the client wants.

**Example HTTP Request:**

```http
GET /products HTTP/1.1
Host: example.com
Accept: application/json
User-Agent: Mozilla/5.0
```

Let's understand each part.

| Component | Description |
|---|---|
| GET | HTTP method |
| /products | Requested resource path |
| HTTP/1.1 | HTTP version |
| Host | Requested hostname |
| Accept | Expected response format |
| User-Agent | Information about the client |

The request may also contain a body, especially when sending data to the server.

## 4. HTTP Methods

HTTP methods describe the action a client wants to perform on a resource.

The most commonly used methods are:

### 1. GET

Used to retrieve information from a server.

**Example:**

```http
GET /users HTTP/1.1
Host: example.com
```

This requests information about users.

### 2. POST

Used to submit data to a server, commonly to create a resource or trigger an operation.

**Example:**

```http
POST /users HTTP/1.1
Host: example.com
Content-Type: application/json

{
  "name": "Vignesh",
  "email": "vignesh@example.com"
}
```

This sends new user information to the server.

### 3. PUT

Used to create or replace the state of a resource at a specific URL.

**Example:**

```http
PUT /users/10 HTTP/1.1
Host: example.com
Content-Type: application/json

{
  "name": "Vignesh",
  "email": "vignesh@example.com"
}
```

This replaces the specified user's resource representation.

### 4. PATCH

Used to partially update an existing resource.

**Example:**

```http
PATCH /users/10 HTTP/1.1
Host: example.com
Content-Type: application/json

{
  "name": "Vignesh Vicky"
}
```

This updates only the supplied field, depending on the API's implementation.

### 5. DELETE

Used to request the deletion of a resource.

**Example:**

```http
DELETE /users/10 HTTP/1.1
Host: example.com
```

This requests deletion of the user with ID 10.

### HTTP Methods Comparison

| Method | Purpose |
|---|---|
| GET | Retrieve data |
| POST | Submit data |
| PUT | Create or replace a resource |
| PATCH | Partially update a resource |
| DELETE | Delete a resource |

**Important:**

GET and DELETE are defined as safe or idempotent respectively in different ways:

- GET is a safe and idempotent method.
- PUT and DELETE are idempotent.
- POST is not generally idempotent.
- PATCH is not necessarily idempotent.

An idempotent operation means repeating the same request has the same intended effect as performing it once.

## 5. HTTP Status Codes

When a server receives a request, it returns a status code to indicate the result.

HTTP status codes are divided into five categories.

| Category | Meaning |
|---|---|
| 1xx | Informational |
| 2xx | Success |
| 3xx | Redirection |
| 4xx | Client Error |
| 5xx | Server Error |

### Common HTTP Status Codes

**1xx – Informational**

- `100 Continue` – The server received the initial request information and the client may continue.

**2xx – Success**

- `200 OK` – Request completed successfully.
- `201 Created` – A resource was created successfully.
- `204 No Content` – Request succeeded without a response body.

**3xx – Redirection**

- `301 Moved Permanently` – Resource has moved permanently.
- `302 Found` – Temporary redirection.
- `304 Not Modified` – Cached resource can be reused.

**4xx – Client Error**

- `400 Bad Request` – Invalid request.
- `401 Unauthorized` – Authentication is required or failed.
- `403 Forbidden` – Server refuses access.
- `404 Not Found` – Requested resource does not exist.
- `405 Method Not Allowed` – HTTP method is not supported for the resource.

**5xx – Server Error**

- `500 Internal Server Error` – Unexpected server-side error.
- `502 Bad Gateway` – Gateway received an invalid response from an upstream server.
- `503 Service Unavailable` – Server is temporarily unable to handle the request.
- `504 Gateway Timeout` – Gateway did not receive a timely response from an upstream server.

### Understanding Status Codes

Imagine you open a website and receive:

```text
HTTP/1.1 200 OK
```

This means the request was successfully processed.

If you receive:

```text
HTTP/1.1 404 Not Found
```

The requested resource could not be found.

If you receive:

```text
HTTP/1.1 502 Bad Gateway
```

A gateway or proxy server encountered a problem communicating with an upstream server.

Status codes are useful when investigating application and deployment problems.

## 6. What is HTTPS?

**HTTPS (Hypertext Transfer Protocol Secure)** is the secure version of HTTP.

It uses TLS (Transport Layer Security) to protect communication between a client and a server.

With HTTPS:

- Data is encrypted during transmission.
- The server's identity can be verified using a certificate.
- Data integrity is protected against unauthorized modification during transmission.

**Example:**

```text
https://example.com
```

The `https://` prefix indicates that the browser is using HTTPS.

### Why Do We Need HTTPS?

Imagine a user logs in to a website and enters a username and password.

With unencrypted HTTP, the transmitted information can potentially be read by someone who intercepts the traffic.

HTTPS protects the communication by encrypting the data.

This is important for:

- Login pages
- Online banking
- Payment applications
- APIs
- Admin dashboards
- Cloud applications

## 7. What is TLS?

**TLS (Transport Layer Security)** is a security protocol that protects data exchanged between two communicating systems.

It provides three important security features.

### 1. Encryption

Encryption converts readable data into an unreadable form during transmission.

This helps prevent unauthorized parties from reading the communication.

### 2. Authentication

Authentication helps verify the identity of the server.

For HTTPS websites, this is commonly done using digital certificates.

### 3. Data Integrity

TLS helps detect whether transmitted data has been modified during communication.

This protects against unauthorized changes to the data.

**Note:** SSL (Secure Sockets Layer) is an older security protocol. It has been replaced by TLS and should not be used for modern secure connections.

## 8. How HTTPS Connection Works

When you open an HTTPS website, the browser and server establish a secure connection using TLS.

This process is commonly called the **TLS Handshake**.

Let's understand the simplified process.

```mermaid
sequenceDiagram
    participant B as Browser
    participant S as Web Server

    B->>S: ClientHello
    S-->>B: ServerHello and Certificate
    Note over B: Validates server certificate
    B->>S: Key Exchange and Handshake Messages
    Note over B,S: Establish shared session keys
    B->>S: Encrypted HTTP Request
    S-->>B: Encrypted HTTP Response
```

### Step 1 – ClientHello

The browser starts the TLS handshake by sending a ClientHello message.

It includes supported TLS versions, cipher suites and other connection information.

### Step 2 – ServerHello and Certificate

The server responds with a ServerHello message and provides its digital certificate.

The certificate contains information about the server's identity and its public key.

### Step 3 – Certificate Validation

The browser checks whether the certificate is valid.

It verifies information such as:

- Certificate hostname
- Certificate validity period
- Certificate issuer and trust chain
- Other certificate requirements

### Step 4 – Establish Session Keys

The browser and server perform the required key exchange to establish shared session keys.

These keys are used to encrypt and protect the communication.

### Step 5 – Secure Communication

After the TLS handshake is completed, HTTP messages are exchanged through the secure connection.

The browser can now send encrypted requests and receive encrypted responses.

**Note:** This is a simplified explanation of TLS 1.3. The exact handshake messages differ between TLS versions and configurations.

## 9. What is an SSL/TLS Certificate?

A digital certificate is used to establish trust in a server's identity.

It is issued by a Certificate Authority (CA) or obtained through a trusted certificate-management process.

A certificate generally contains:

- Domain name
- Public key
- Certificate issuer
- Validity period
- Digital signature

### Example

When you visit:

```text
https://example.com
```

Your browser checks whether the server presents a valid certificate for `example.com`.

If the certificate is invalid, expired or does not match the hostname, the browser may display a security warning.

### Common Certificate Types

| Certificate Type | Purpose |
|---|---|
| Domain Validated (DV) | Verifies control of the domain |
| Organization Validated (OV) | Includes organization identity validation |
| Extended Validation (EV) | Applies additional organization validation requirements |
| Wildcard | Covers a domain and its subdomains at the specified level |

**Important:** A valid HTTPS certificate does not automatically mean that a website or its content is trustworthy. It protects the connection and helps verify the server's domain identity.

## 10. HTTP vs HTTPS

| Feature | HTTP | HTTPS |
|---|---|---|
| Security | No TLS protection | Uses TLS |
| Encryption | No transport encryption | Encrypted communication |
| Authentication | No TLS certificate authentication | Server certificate authentication |
| Data Integrity | No TLS integrity protection | TLS integrity protection |
| Default Port | 80 | 443 |
| URL | `http://` | `https://` |

HTTPS is recommended for modern websites and applications.

## 11. Common HTTP Headers and Cookies

HTTP headers provide additional information about a request or response.

They help the client and server understand how data should be handled.

### Common HTTP Headers

| Header | Purpose |
|---|---|
| Host | Identifies the requested hostname |
| Content-Type | Describes the format of the message body |
| Content-Length | Indicates the message body size in bytes |
| Authorization | Carries authentication credentials or tokens |
| Accept | Specifies acceptable response formats |
| User-Agent | Identifies information about the client |
| Cache-Control | Controls caching behavior |
| Set-Cookie | Sends a cookie from server to client |

### What are Cookies?

Cookies are small pieces of data stored by the browser for a website.

They are commonly used for:

- Maintaining login sessions
- Remembering user preferences
- Tracking application state
- Managing shopping cart information

**Example:**

```http
Set-Cookie: session_id=abc123; Secure; HttpOnly; SameSite=Lax
```

Here:

- `Secure` – Browser sends the cookie only over secure connections.
- `HttpOnly` – JavaScript cannot directly access the cookie.
- `SameSite=Lax` – Helps restrict certain cross-site cookie requests.

Cookies may contain session identifiers, so they must be handled securely.

## 12. Useful Linux Commands for HTTP & HTTPS

Linux provides tools to inspect HTTP responses and test website connectivity.

### 1. Check HTTP Response Headers

```bash
curl -I https://example.com
```

Displays the response headers without downloading the complete response body.

**Example Output:**

```text
HTTP/2 200
content-type: text/html
cache-control: max-age=86000
```

This indicates that the server returned a successful response.

### 2. Display Detailed Connection Information

```bash
curl -v https://example.com
```

Displays detailed connection information, including TLS negotiation and HTTP communication.

This is useful when investigating HTTPS connection problems.

### 3. Check HTTP Status Code Only

```bash
curl -s -o /dev/null -w "%{http_code}\n" https://example.com
```

**Example Output:**

```text
200
```

This command displays only the HTTP status code.

### 4. Test an HTTP Request Method

```bash
curl -X GET https://example.com
```

Sends a GET request to the specified URL.

For an API, you can also send a POST request with JSON data:

```bash
curl -X POST https://example.com/api/users \
  -H "Content-Type: application/json" \
  -d '{"name":"Vignesh"}'
```

This sends JSON data to the API endpoint.

**Note:** Use real API endpoints and valid request data when testing applications.

## 13. HTTP, HTTPS & TLS in DevOps

These concepts are important when deploying and managing applications.

### 1. Application Deployment

When deploying web applications, HTTP and HTTPS allow users and services to communicate with the application.

### 2. Reverse Proxy Configuration

Web servers and reverse proxies can receive HTTP/HTTPS requests and forward them to backend applications.

### 3. SSL/TLS Certificate Management

DevOps engineers need to manage certificates, renew expired certificates and configure secure connections.

### 4. API Communication

Applications commonly use HTTP methods and status codes when communicating with APIs.

### 5. Troubleshooting

Understanding HTTP status codes helps investigate application and server problems.

For example:

- `404` – Check the requested URL or route.
- `502` – Check the upstream application or proxy configuration.
- `503` – Check application availability and server capacity.
- Certificate errors – Check certificate validity and hostname configuration.

## 14. Key Takeaways

- HTTP is used for communication between clients and web servers.
- HTTP follows a request-response model.
- HTTP methods define the requested operation.
- Status codes indicate the result of an HTTP request.
- HTTPS is HTTP protected using TLS.
- TLS provides encryption, authentication and data integrity.
- Digital certificates help verify server identity.
- HTTP headers provide additional request and response information.
- Cookies help websites maintain sessions and user preferences.
- Linux tools such as `curl` help inspect and troubleshoot HTTP/HTTPS communication.

Understanding HTTP, HTTPS and TLS is essential for working with web applications, APIs and secure application deployments.
