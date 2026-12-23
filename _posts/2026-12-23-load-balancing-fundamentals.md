---
layout: post
title: "Load Balancing Fundamentals"
date: 2026-12-23 10:25:00 +0000
categories: [DevOps, Computer Networking]
tags: [networking, load-balancing, reverse-proxy, high-availability, traffic-distribution]
mermaid: true
---

## 1. What is Load Balancing?

**Load Balancing** is a technique used to distribute incoming network traffic across multiple servers.

Instead of sending every request to a single server, a load balancer distributes requests among available servers.

This helps applications handle more users and reduces the workload on individual servers.

### Example

Imagine an online shopping application running on three servers.

Without load balancing, all users may access one server.

With load balancing, incoming requests are distributed across the three servers.

```mermaid
flowchart TD
    A["Users"] --> B["Load Balancer"]
    B --> C["Application Server 1"]
    B --> D["Application Server 2"]
    B --> E["Application Server 3"]
```

The load balancer acts as an entry point and forwards requests to suitable backend servers.

## 2. Why Is Load Balancing Needed?

When an application becomes popular, a single server may struggle to handle all incoming requests.

Load balancing helps address this problem.

### 1. Distribute Traffic

It distributes incoming requests across multiple servers instead of depending on one server.

### 2. Improve Application Performance

By sharing the workload, load balancing can reduce server overload and improve response times.

### 3. Improve Availability

If one backend server becomes unavailable, the load balancer can stop sending new requests to that server and use healthy servers instead.

### 4. Support Scalability

Organizations can add more backend servers when application traffic increases.

This is called horizontal scaling.

### 5. Reduce Single Server Dependency

A single application server failure does not necessarily make the entire application unavailable if other healthy servers can continue handling requests.

**Important:** A load balancer itself can become a single point of failure. Production systems often use redundant load balancers or managed high-availability services.

## 3. How Load Balancing Works

A load balancer receives incoming requests and selects a backend server based on its configuration and traffic distribution algorithm.

### Working Process

1. A user sends a request to an application.
2. The request reaches the load balancer.
3. The load balancer selects a suitable backend server.
4. The request is forwarded to that server.
5. The backend server processes the request.
6. The response is returned to the user through the load balancer.

```mermaid
sequenceDiagram
    participant U as User
    participant LB as Load Balancer
    participant S1 as Server 1
    participant S2 as Server 2

    U->>LB: Application Request
    LB->>S1: Forward Request
    S1-->>LB: Response
    LB-->>U: Return Response

    U->>LB: Another Request
    LB->>S2: Forward Request
    S2-->>LB: Response
    LB-->>U: Return Response
```

The load balancer selects a backend according to its configured algorithm and server health.

## 4. Load Balancer Components

A load balancing system commonly includes the following components.

### 4.1 Frontend

The frontend is the entry point where client requests reach the load balancer.

It may use an IP address, hostname, and listening port.

### 4.2 Backend Servers

Backend servers are the application servers that process incoming requests.

For example:

- Application Server 1
- Application Server 2
- Application Server 3

### 4.3 Backend Pool

A backend pool is a group of servers configured to receive traffic from the load balancer.

### 4.4 Health Checks

Health checks monitor whether backend servers are available and responding as expected.

### 4.5 Load Balancing Algorithm

The algorithm determines which backend server should receive an incoming request.

### Example Architecture

```mermaid
flowchart TD
    A["Clients"] --> B["Frontend"]
    B --> C["Load Balancer"]
    C --> D["Backend Pool"]
    D --> E["Server 1"]
    D --> F["Server 2"]
    D --> G["Server 3"]
    C --> H["Health Checks"]
    H -.-> E
    H -.-> F
    H -.-> G
```

## 5. Types of Load Balancers

Load balancers can be classified based on how they are deployed and the type of traffic they handle.

### 5.1 Hardware Load Balancer

A hardware load balancer is a dedicated physical device designed to distribute network traffic.

It is commonly used in enterprise data centers.

**Advantages:**

- Dedicated hardware resources.
- High-performance networking capabilities.
- Centralized traffic management.

**Disadvantages:**

- Higher purchase and maintenance costs.
- Requires physical infrastructure.
- Scaling may require additional hardware.

### 5.2 Software Load Balancer

A software load balancer runs as software on a server or virtual machine.

Examples include:

- HAProxy
- NGINX
- Envoy

**Advantages:**

- Flexible configuration.
- Can run on virtual machines or servers.
- Easier to scale using software infrastructure.

### 5.3 Cloud Load Balancer

A cloud load balancer is a managed service provided by a cloud platform.

Examples include:

- AWS Elastic Load Balancing
- Azure Load Balancer
- Google Cloud Load Balancing

Cloud load balancers help distribute traffic without requiring organizations to manage dedicated physical load balancing hardware.

## 6. Layer 4 vs Layer 7 Load Balancing

Load balancers can operate at different layers of the networking model.

Two commonly used types are Layer 4 and Layer 7 load balancing.

### 6.1 Layer 4 Load Balancing

Layer 4 load balancing operates at the Transport Layer.

It uses information such as:

- Source IP address
- Destination IP address
- Source port
- Destination port
- TCP or UDP protocol

It distributes traffic without needing to understand the full HTTP request.

**Example:**

A TCP connection arriving at port 443 can be forwarded to one of several backend servers.

### 6.2 Layer 7 Load Balancing

Layer 7 load balancing operates at the Application Layer.

It can inspect application-level information such as:

- HTTP URL path
- Hostname
- HTTP headers
- Cookies
- Request method

It can route requests based on application requirements.

**Example:**

- `/api` → API Server
- `/images` → Image Server
- `/admin` → Admin Application

### Comparison

| Feature | Layer 4 | Layer 7 |
|---|---|---|
| OSI Layer | Transport | Application |
| Traffic Information | IP, port, protocol | HTTP details and application information |
| Routing Decision | Network connection information | Application request information |
| Protocol Examples | TCP, UDP | HTTP, HTTPS |
| Common Use | General TCP/UDP distribution | Web application routing |

### Example

```mermaid
flowchart TD
    A["Incoming Request"] --> B{"Load Balancing Type"}
    B -->|Layer 4| C["IP and Port Based Decision"]
    B -->|Layer 7| D["HTTP Host or Path Based Decision"]
    C --> E["Backend Server"]
    D --> F["Selected Application"]
```

**Note:** Layer 7 load balancing may require TLS termination or inspection to read encrypted HTTPS application data. Layer 4 forwarding can also pass encrypted traffic without decrypting it.

## 7. Load Balancing Algorithms

A load balancing algorithm determines how incoming requests are distributed among backend servers.

Different algorithms are suitable for different workloads.

### 7.1 Round Robin

Round Robin distributes requests to servers one after another.

Example:

```text
Request 1 → Server 1
Request 2 → Server 2
Request 3 → Server 3
Request 4 → Server 1
Request 5 → Server 2
```

It is simple and commonly used when servers have similar capabilities.

### 7.2 Weighted Round Robin

Weighted Round Robin distributes requests according to assigned server weights.

A server with a higher weight receives a larger share of requests.

Example:

| Server | Weight |
|---|---:|
| Server 1 | 3 |
| Server 2 | 2 |
| Server 3 | 1 |

Server 1 receives a larger share of traffic than Server 2 and Server 3.

### 7.3 Least Connections

The Least Connections algorithm sends new connections to the server with the fewest active connections.

It can be useful when requests have different processing times.

### 7.4 IP Hash

IP Hash uses the client's IP address to determine a backend server.

This can help direct requests from the same client to the same server, depending on the configuration.

However, changes in the backend pool or client IP visibility can affect the mapping.

### 7.5 Random

The Random algorithm selects a backend server randomly from the available servers.

It can be useful in environments where a simple distribution method is sufficient.

### Algorithm Comparison

| Algorithm | How It Works |
|---|---|
| Round Robin | Sends requests in sequence |
| Weighted Round Robin | Uses assigned server weights |
| Least Connections | Selects the server with fewer active connections |
| IP Hash | Uses client IP to select a server |
| Random | Selects a server randomly |

No single algorithm is best for every application. The right choice depends on server capacity, request behavior, and application requirements.

## 8. Health Checks and Backend Servers

A load balancer must know whether its backend servers are healthy before sending traffic to them.

A **Health Check** is a process used to verify whether a backend server is available and able to handle requests.

### Types of Health Checks

**1. TCP Health Check**

Checks whether a TCP connection can be established to the backend server on a specified port.

**2. HTTP Health Check**

Sends an HTTP request to a configured endpoint and checks the response.

For example:

```text
GET /health
```

The application may return:

```text
HTTP/1.1 200 OK
```

This indicates that the health endpoint responded successfully.

**3. HTTPS Health Check**

Uses HTTPS to check an application endpoint securely.

### What Happens When a Server Fails?

Suppose a load balancer manages three backend servers.

If Server 2 becomes unhealthy, the load balancer can stop sending new requests to it.

```mermaid
flowchart TD
    A["Load Balancer"] --> B["Server 1 - Healthy"]
    A -.-> C["Server 2 - Unhealthy"]
    A --> D["Server 3 - Healthy"]
    E["Health Checks"] --> B
    E --> C
    E --> D
```

After Server 2 becomes healthy again, the load balancer may add it back to the available backend pool.

The exact behavior depends on health-check thresholds and load balancer configuration.

## 9. Session Persistence (Sticky Sessions)

**Session Persistence**, also called Sticky Sessions, is a feature that helps direct requests from the same client to the same backend server for a period of time.

It is useful for applications that store session information locally on a backend server.

### Example

A user logs into an application through a load balancer.

The load balancer directs the user to Server 1.

With session persistence enabled, later requests from that user are directed to Server 1 while the persistence rule remains valid.

```mermaid
flowchart TD
    A["User"] --> B["Load Balancer"]
    B --> C["Server 1"]
    C --> D["User Session"]
    A --> E["Next Request"]
    E --> B
    B --> C
```

### Why Is Session Persistence Needed?

Some older or stateful applications store session information on individual servers.

If the next request reaches another server, that server may not have the user's session information.

Sticky sessions can help avoid this problem.

### Alternative: Shared Session Storage

A more scalable design is to store session information in a shared system.

Examples include:

- Redis
- Database-backed sessions
- Distributed session storage

This allows multiple backend servers to access the same session information.

**Note:** Sticky sessions can create uneven traffic distribution and do not automatically protect sessions when a backend server fails.

## 10. Load Balancer vs Reverse Proxy

A load balancer and a reverse proxy are related technologies, but their primary purposes are different.

### Reverse Proxy

A reverse proxy receives client requests and forwards them to backend servers.

It can provide:

- Request forwarding
- TLS termination
- URL-based routing
- Caching
- Access control

### Load Balancer

A load balancer distributes incoming traffic across multiple backend servers.

It can provide:

- Traffic distribution
- Backend health checks
- Failover to healthy servers
- Connection management

### Comparison

| Feature | Reverse Proxy | Load Balancer |
|---|---|---|
| Main Purpose | Forward client requests to backend services | Distribute traffic across backend servers |
| Traffic Distribution | May support it | Core function |
| TLS Termination | Commonly supported | Commonly supported |
| Health Checks | Depends on implementation | Commonly supported |
| Backend Routing | Yes | Yes |

Some software, such as NGINX and HAProxy, can perform both reverse proxy and load balancing functions.

## 11. Load Balancing in Enterprise and Cloud Networks

Load balancing is widely used in enterprise applications and cloud infrastructure.

### Enterprise Example

An organization hosts a web application using multiple application servers.

A load balancer distributes incoming user requests among those servers.

```mermaid
flowchart TD
    A["Internet Users"] --> B["Enterprise Load Balancer"]
    B --> C["Web Server 1"]
    B --> D["Web Server 2"]
    B --> E["Web Server 3"]
    C --> F["Database"]
    D --> F
    E --> F
```

### AWS Load Balancing

AWS provides Elastic Load Balancing (ELB), a managed service that distributes incoming traffic across supported targets.

Common types include:

**1. Application Load Balancer (ALB)**

- Operates at Layer 7.
- Supports HTTP and HTTPS traffic.
- Can route requests based on hostnames and URL paths.

**2. Network Load Balancer (NLB)**

- Operates primarily at Layer 4.
- Supports TCP, UDP, and TLS traffic.
- Designed for high-performance network traffic handling.

**3. Gateway Load Balancer (GWLB)**

- Helps deploy, scale, and manage virtual network appliances.
- Commonly used for traffic inspection and security appliances.

**4. Classic Load Balancer (CLB)**

- An older generation of AWS load balancer.
- Supports basic Layer 4 and Layer 7 load balancing capabilities.

For new AWS designs, Application Load Balancer and Network Load Balancer are commonly considered based on application requirements.

## 12. Common Load Balancing Problems

Load balancing can introduce problems when backend servers or configurations are incorrect.

| Problem | Possible Reason |
|---|---|
| Application is unavailable | All backend servers are unhealthy |
| Some requests fail | One backend server has an application issue |
| Uneven traffic distribution | Incorrect algorithm or different server capacities |
| Users lose sessions | Session information is stored locally |
| High response time | Backend server overload |
| Health checks fail | Incorrect endpoint, port, or health-check configuration |
| HTTPS errors | Certificate or TLS configuration issue |
| Backend connection timeout | Network, firewall, or application problem |

### Troubleshooting Approach

When investigating load balancing problems:

1. Check the load balancer status.
2. Verify backend server health.
3. Review the configured health-check endpoint.
4. Check traffic distribution and backend capacity.
5. Inspect load balancer and application logs.
6. Verify firewall and network connectivity.
7. Check TLS certificates and routing rules where applicable.

Remember that a load balancer cannot fix every application problem. Backend application errors, database failures, and network issues can still affect availability.

## 13. Key Takeaways

- Load balancing distributes incoming traffic across multiple backend servers.
- It helps improve application scalability and availability.
- Layer 4 load balancing uses transport and network connection information.
- Layer 7 load balancing can make routing decisions using application-level information.
- Round Robin, Weighted Round Robin, Least Connections, IP Hash, and Random are common algorithms.
- Health checks identify unavailable backend servers.
- Sticky sessions can keep a client's requests on the same backend server.
- Reverse proxies and load balancers have related but different primary purposes.
- AWS provides ALB, NLB, GWLB, and Classic Load Balancer.
- Proper load balancing configuration helps applications handle traffic reliably.
