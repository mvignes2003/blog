---
layout: post
title: "Static and Dynamic Routing Basics"
date: 2026-12-23 10:05:00 +0000
categories: [DevOps, Computer Networking]
tags: [networking, static-routing, dynamic-routing, routing-protocols]
mermaid: true
---

## 1. What is Static Routing?

**Static Routing** is a routing method where network routes are manually configured by a network administrator.

The administrator specifies the destination network and the next-hop router or outgoing interface.

The route does not automatically change when the network topology changes. An administrator must update it when necessary.

### Example

Suppose an organization has two networks:

- Network A: `192.168.1.0/24`
- Network B: `192.168.2.0/24`

A router connects these networks.

An administrator can manually configure a route to Network B through the appropriate next-hop address.

Static routing is commonly used in small networks, simple infrastructure, and predictable network environments.

## 2. How Static Routing Works

In static routing, the administrator manually adds the required route to the routing table.

The router uses that route whenever a packet matches its destination network.

### Example

```text
Network A                  Network B
192.168.1.0/24             192.168.2.0/24
      |                           |
      |                           |
      v                           v
   Router A ------------------ Router B
            192.168.1.1
            192.168.2.1
```

If Router A needs to reach Network B, a static route can specify Router B as the next hop.

The route tells Router A where to forward packets destined for `192.168.2.0/24`.

**Important:** The next-hop address must be reachable through an appropriate interface or existing route.

## 3. Advantages and Limitations of Static Routing

### Advantages

- Simple to understand and configure in small networks.
- Provides predictable routing paths.
- Does not require dynamic routing protocol exchanges.
- Gives administrators direct control over configured routes.
- Can reduce routing protocol overhead.

### Limitations

- Routes must be manually maintained.
- Network changes require administrator intervention.
- Managing many routes becomes difficult.
- Automatic adaptation to network failures is limited.
- Incorrect configuration can cause connectivity problems.

Static routing is suitable when the network is small and its structure does not change frequently.

## 4. What is Dynamic Routing?

**Dynamic Routing** is a routing method in which routers automatically exchange network information using routing protocols.

Instead of manually configuring every destination route, routers learn available networks from other routers.

They can update their routing tables when network conditions or topology change.

For example, if a network link fails, routers using a suitable dynamic routing protocol may learn an alternative path and update their routing tables.

### Example

```mermaid
flowchart TD
    A["Router A"] <-->|"Routing Information"| B["Router B"]
    B <-->|"Routing Information"| C["Router C"]
    A --> D["Network A"]
    C --> E["Network C"]
    B --> F["Network B"]
```

Routers exchange information and build their routing tables based on the routing protocol they use.

**Important:** Dynamic routing does not mean every network change is handled instantly. Detection and route convergence take time and depend on the protocol and network configuration.

## 5. How Dynamic Routing Works

Dynamic routing protocols allow routers to share information about reachable networks.

A simplified process is:

1. Routers run a routing protocol.
2. They exchange routing information with other routers.
3. Each router learns available destination networks.
4. The routing protocol evaluates available paths.
5. The router selects the best route according to its protocol.
6. Routing tables are updated when network information changes.

### Dynamic Routing Process

```mermaid
flowchart TD
    A["Routers Start Routing Protocol"] --> B["Exchange Network Information"]
    B --> C["Learn Available Routes"]
    C --> D["Evaluate Available Paths"]
    D --> E["Select Best Path"]
    E --> F["Update Routing Table"]
    F --> G{"Network Change?"}
    G -->|Yes| B
    G -->|No| F
```

The exact process depends on the routing protocol.

## 6. Routing Protocols – RIP, OSPF, EIGRP & BGP

A **Routing Protocol** is a set of rules that routers use to exchange routing information and determine paths to destination networks.

Different protocols use different methods to select routes.

### 6.1 RIP – Routing Information Protocol

RIP is a distance-vector routing protocol.

It uses hop count to select a route.

A hop represents one router crossed while reaching a destination.

Important points:

- Maximum usable hop count is 15.
- A route with 16 hops is considered unreachable.
- Periodically exchanges routing information.
- Suitable mainly for small and simple networks.
- Has limited scalability compared with modern routing protocols.

### 6.2 OSPF – Open Shortest Path First

OSPF is a link-state routing protocol.

Routers exchange information about network links and build a view of the network topology.

They use the Shortest Path First (SPF) algorithm to calculate suitable routes.

Important points:

- Commonly used in enterprise networks.
- Supports hierarchical network design using areas.
- Uses cost as its routing metric.
- Supports faster network adaptation than traditional RIP in many deployments.
- Commonly used within an organization or autonomous system.

### 6.3 EIGRP – Enhanced Interior Gateway Routing Protocol

EIGRP is an advanced distance-vector routing protocol, often described as an advanced distance-vector or hybrid protocol.

It uses multiple factors, including bandwidth and delay, in its route calculations.

Important points:

- Uses the DUAL algorithm.
- Supports rapid route recalculation in suitable network designs.
- Commonly associated with Cisco environments.
- Can support unequal-cost load balancing.

### 6.4 BGP – Border Gateway Protocol

BGP is the routing protocol used to exchange routing information between autonomous systems.

An **Autonomous System (AS)** is a group of IP networks managed under a common routing policy.

BGP is essential to Internet routing because it helps networks exchange information about reachable IP prefixes.

Important points:

- Used between Internet service providers and large networks.
- Exchanges routing information between autonomous systems.
- Uses path attributes and routing policies to select routes.
- Supports large-scale Internet routing.
- Can also be used within an autonomous system through iBGP.

### Routing Protocol Comparison

| Protocol | Type | Main Selection Method | Common Use |
|---|---|---|---|
| RIP | Distance Vector | Hop Count | Small networks |
| OSPF | Link State | Cost | Enterprise networks |
| EIGRP | Advanced Distance Vector | Bandwidth, Delay and other metrics | Enterprise networks |
| BGP | Path Vector | Path attributes and policies | Internet and inter-network routing |

**Note:** RIP, OSPF and EIGRP are commonly classified as Interior Gateway Protocols (IGPs). BGP is an Exterior Gateway Protocol (EGP).

## 7. Static vs Dynamic Routing

Both methods help routers find paths to destination networks, but they work differently.

| Feature | Static Routing | Dynamic Routing |
|---|---|---|
| Configuration | Manual | Automatic route learning |
| Route Updates | Administrator updates | Routing protocol updates |
| Network Changes | Usually require manual changes | Can adapt automatically |
| Complexity | Simple for small networks | Requires protocol configuration |
| Scalability | Limited for large networks | Better for larger networks |
| Resource Usage | Low routing protocol overhead | Uses resources for protocol operations |
| Example | Manually configured route | OSPF or BGP |

### When to Use Each?

**Static Routing:**

- Small office networks.
- Simple network environments.
- Fixed network paths.
- Specific routes that administrators want to control manually.

**Dynamic Routing:**

- Large enterprise networks.
- Networks with multiple routers.
- Environments with changing network topology.
- Networks that require automatic route learning and updates.

Some networks use both static and dynamic routing together.

## 8. Routing Metrics and Best Path Selection

When multiple routes are available to reach the same destination, routers need a method to select the preferred path.

A **Routing Metric** is a value used by a routing protocol to compare available routes.

Different routing protocols use different metrics.

Examples:

| Metric | Meaning |
|---|---|
| Hop Count | Number of routers crossed |
| Cost | Calculated value used to compare paths |
| Bandwidth | Link capacity |
| Delay | Time taken for data to travel through a path |
| Path Attributes | Information used by BGP to evaluate routes |

### Example: Route Selection

Suppose a router has two possible paths to reach the same destination.

```text
             Path A
          2 Router Hops
        /               \
Router A                 Destination
        \               /
          Path B
          4 Router Hops
```

If RIP is used and both paths are otherwise valid, Path A is preferred because it has fewer hops.

However, a different routing protocol may consider other metrics.

**Important:** Routers do not always select the physically shortest or fastest path. The selected route depends on the routing protocol, its metrics, routing policies, and route preference rules.

## 9. Basic Static Route Configuration in Linux

Linux supports static route configuration through the `ip route` command.

Consider the following example:

```text
Linux Server IP: 192.168.1.10/24
Gateway:         192.168.1.1
Destination:     192.168.2.0/24
```

### Add a Static Route

```bash
sudo ip route add 192.168.2.0/24 via 192.168.1.1
```

This adds a route to `192.168.2.0/24` through the specified gateway.

### Verify the Route

```bash
ip route
```

### Check the Selected Route

```bash
ip route get 192.168.2.20
```

This shows how Linux would route traffic to the destination.

### Remove the Static Route

```bash
sudo ip route del 192.168.2.0/24
```

**Note:** These commands configure routes in the Linux routing table. The example assumes the gateway is reachable through an existing interface and route. These manually added routes are normally temporary and may not survive a reboot.

## 10. Dynamic Routing in Real-World Networks

Dynamic routing is commonly used in networks where multiple routers need to exchange network information.

### Enterprise Networks

Organizations use protocols such as OSPF to exchange routes between routers across different departments, buildings, and data centers.

### Internet Service Providers

BGP allows Internet service providers and other autonomous systems to exchange information about reachable networks.

### Large Infrastructure

Dynamic routing helps maintain connectivity when network links or available paths change.

### Cloud and Hybrid Networks

Cloud networking may use managed routing services and route tables. Some hybrid environments also use dynamic routing protocols such as BGP to exchange routes between on-premises networks and cloud networks.

**Note:** Cloud route tables and routing protocols are related but are not the same thing. A cloud provider may manage routing internally while exposing configurable route tables to customers.

## 11. Key Takeaways

- Static routing uses manually configured routes.
- Dynamic routing allows routers to learn routes through routing protocols.
- RIP uses hop count to select routes.
- OSPF uses link-state information and cost.
- EIGRP uses multiple metrics and the DUAL algorithm.
- BGP exchanges routing information between autonomous systems.
- Routing metrics help protocols compare available paths.
- Linux supports static route configuration using `ip route`.
- Static and dynamic routing can work together in real-world networks.
