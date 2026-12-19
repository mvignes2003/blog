---
layout: post
title: "Static IP and DHCP Configuration"
date: 2026-12-19 12:05:00 +0000
categories: [DevOps, Linux Administration]
tags: [linux, networking, dhcp, static-ip]
mermaid: true
---

Every device connected to a network needs an IP address to communicate with other devices.

In Linux, an IP address can be assigned in two common ways:

- Automatically using DHCP.
- Manually using a Static IP configuration.

For example, a laptop usually receives its IP address automatically from a router.

However, a server may need a fixed IP address so that other devices can access it using the same address.

In this article, we will learn how DHCP and Static IP configuration work and how to configure them on Ubuntu Server using Netplan.

## 1. What is DHCP?

DHCP stands for **Dynamic Host Configuration Protocol**.

It automatically provides network configuration to devices when they connect to a network.

A DHCP server can provide:

- IP address.
- Subnet information.
- Default gateway.
- DNS server addresses.

For example, when a Linux server connects to a network, a DHCP server may automatically assign:

```text
IP Address : 192.168.1.100
Subnet     : 255.255.255.0
Gateway    : 192.168.1.1
DNS        : 192.168.1.1
```

The device receives this configuration without requiring us to enter each value manually.

### How DHCP Works

DHCP commonly follows four steps:

1. Discover – The client searches for a DHCP server.
2. Offer – The DHCP server offers an available IP address.
3. Request – The client requests the offered address.
4. Acknowledge – The DHCP server confirms the configuration.

This process is commonly called DORA.

```mermaid
flowchart TD
    A["DHCP Client"] --> B["Discover"]
    B --> C["DHCP Server"]
    C --> D["Offer"]
    D --> E["Request"]
    E --> C
    C --> F["Acknowledge"]
    F --> G["IP Configuration Assigned"]
```

DHCP makes network configuration easier, especially when many devices connect to the same network.

## 2. What is a Static IP Address?

A Static IP Address is an IP address configured manually and intended to remain the same.

For example:

```text
IP Address : 192.168.1.50
Subnet     : 255.255.255.0
Gateway    : 192.168.1.1
DNS        : 8.8.8.8
```

Unlike a typical DHCP assignment, the administrator specifies the network configuration.

### Why Do Servers Use Static IP Addresses?

Static IP addresses are useful for servers because:

- Other devices can access the server using a consistent address.
- Administrators can connect to the server more easily.
- Applications can communicate with known server addresses.
- Network services can use predictable IP addresses.

For example, if an Ubuntu server hosts a web application, using a stable IP address makes it easier for other devices to access that application.

**Important:** A manually configured static IP must not conflict with another device's IP address.

## 3. DHCP vs Static IP

| Feature | DHCP | Static IP |
|---|---|---|
| Configuration | Automatic | Manual |
| IP Assignment | DHCP server | Administrator |
| Management | Easier for many devices | Requires planning |
| Address Stability | May change | Intended to remain fixed |
| Common Usage | Laptops and client devices | Servers and network devices |

Both methods are useful depending on network requirements.

## 4. Understanding Netplan

Ubuntu uses a network configuration tool called **Netplan**.

Netplan allows administrators to configure network interfaces using YAML configuration files.

These files are commonly stored in:

```bash
/etc/netplan/
```

Netplan reads the configuration and applies it through a network backend such as:

- `systemd-networkd`
- `NetworkManager`

Ubuntu Server commonly uses `systemd-networkd`.

### Check Netplan Configuration Files

Run:

```bash
ls /etc/netplan/
```

You may see a file such as:

```text
50-cloud-init.yaml
```

The filename can differ depending on the Ubuntu installation.

To view the configuration:

```bash
sudo cat /etc/netplan/*.yaml
```

This helps us understand the existing network settings before making changes.

## 5. Identify Your Network Interface

Before configuring an IP address, we need to identify the correct network interface.

Run:

```bash
ip link
```

For a shorter output:

```bash
ip -br link
```

Example:

```text
lo       UNKNOWN
ens33    UP
```

In this example:

- `lo` is the loopback interface.
- `ens33` is the network interface connected to the network.

Your interface name may be different.

To check its current IP address:

```bash
ip -br addr
```

Use your actual interface name in the Netplan configuration.

## 6. Configuring DHCP on Ubuntu Server

Let's configure an interface to receive its IP address automatically using DHCP.

### Step 1: Open the Netplan Configuration

First, identify the existing configuration file:

```bash
ls /etc/netplan/
```

Open the appropriate YAML file.

For example:

```bash
sudo nano /etc/netplan/50-cloud-init.yaml
```

The filename above is only an example. Use the file available on your server.

### Step 2: Configure DHCP

Add or update the interface configuration:

```yaml
network:
  version: 2
  ethernets:
    ens33:
      dhcp4: true
```

Explanation:

- `network` – Main network configuration.
- `version: 2` – Netplan configuration format version.
- `ethernets` – Ethernet interface configuration.
- `ens33` – Network interface name.
- `dhcp4: true` – Enables DHCP for IPv4.

Replace `ens33` with your actual interface name.

### Step 3: Validate the Configuration

Before applying changes, generate and validate the configuration:

```bash
sudo netplan generate
```

If there are no errors, continue.

### Step 4: Apply the Configuration

```bash
sudo netplan apply
```

This applies the network configuration.

### Step 5: Verify the IP Address

```bash
ip -br addr
```

Check whether the interface received an IP address.

To verify the default route:

```bash
ip route
```

To test connectivity:

```bash
ping -c 4 8.8.8.8
```

Your Ubuntu server should now obtain its IPv4 configuration through DHCP.

## 7. Configuring a Static IP on Ubuntu Server

Now let's configure a fixed IP address manually.

Imagine the network uses the following configuration:

```text
IP Address : 192.168.1.50
Subnet     : /24
Gateway    : 192.168.1.1
DNS        : 8.8.8.8
```

These are example values. Before using them, check your actual network configuration and make sure the IP address is available.

### Step 1: Open the Netplan Configuration

```bash
sudo nano /etc/netplan/50-cloud-init.yaml
```

Use your actual Netplan configuration filename.

### Step 2: Configure Static IP

Add or update the configuration:

```yaml
network:
  version: 2
  ethernets:
    ens33:
      dhcp4: false
      addresses:
        - 192.168.1.50/24
      routes:
        - to: default
          via: 192.168.1.1
      nameservers:
        addresses:
          - 8.8.8.8
          - 8.8.4.4
```

Explanation:

| Configuration | Purpose |
|---|---|
| `dhcp4: false` | Disables automatic IPv4 configuration |
| `addresses` | Sets the static IP address |
| `/24` | Network prefix length |
| `routes` | Defines network routes |
| `to: default` | Defines the default route |
| `via` | Specifies the gateway |
| `nameservers` | Configures DNS servers |

**Important:** YAML uses indentation to define its structure. Use spaces consistently and avoid tabs.

### Step 3: Validate the Configuration

Run:

```bash
sudo netplan generate
```

This checks the configuration and generates the required network backend files.

### Step 4: Apply the Configuration Safely

If you are working directly on the server console, you can apply the configuration:

```bash
sudo netplan apply
```

If you are connected through SSH, use:

```bash
sudo netplan try
```

This temporarily applies the configuration and asks you to confirm it.

If connectivity is lost and the configuration is not confirmed, Netplan attempts to roll back the changes.

### Step 5: Verify the Configuration

Check the IP address:

```bash
ip addr
```

Check the default gateway:

```bash
ip route
```

Check connectivity to the gateway:

```bash
ping -c 4 192.168.1.1
```

Check external connectivity:

```bash
ping -c 4 8.8.8.8
```

Check DNS resolution:

```bash
getent hosts google.com
```

If these checks work, the static network configuration is likely functioning correctly.

## 8. Understanding DHCP Reservation

There is another way to give a device a consistent IP address.

It is called a **DHCP Reservation**.

In this method, the router or DHCP server reserves a particular IP address for a device based on its MAC address.

For example:

```text
Device MAC Address : 00:1A:2B:3C:4D:5E
Reserved IP        : 192.168.1.50
```

Whenever the device requests an IP address, the DHCP server assigns the reserved address.

### Static IP vs DHCP Reservation

- Static IP – The IP address is configured directly on the device.
- DHCP Reservation – The IP address is reserved and assigned by the DHCP server.

Both methods can provide a consistent IP address.

## 9. Troubleshooting Network Configuration

Sometimes, a network configuration may not work as expected.

Here are some useful commands for troubleshooting.

### Check Network Interface Status

```bash
ip link
```

Check whether the interface is enabled and operational.

### Check Assigned IP Address

```bash
ip addr
```

Verify whether the expected IP address is assigned.

### Check Routing Information

```bash
ip route
```

Verify that the default gateway is configured correctly.

### Check Netplan Configuration

```bash
sudo netplan generate
```

This helps identify Netplan configuration errors.

### Check Network Service Status

On Ubuntu systems using systemd-networkd:

```bash
systemctl status systemd-networkd
```

### Check Network Logs

```bash
sudo journalctl -u systemd-networkd -n 50
```

This displays recent network service logs.

If your server uses NetworkManager instead, inspect its status and logs rather than assuming systemd-networkd is managing the interface.

## 10. Common Mistakes to Avoid

When configuring IP addresses, avoid these common mistakes:

- Using the wrong network interface name.
- Entering an incorrect IP address.
- Configuring the wrong subnet prefix.
- Entering an incorrect gateway.
- Forgetting DNS configuration.
- Using an IP address already assigned to another device.
- Making YAML indentation mistakes.
- Applying network changes without checking the configuration.

**Important:** If you are connected to a remote server through SSH, an incorrect network configuration can disconnect you. Always keep console access or another recovery method available before changing network settings.

Also, some cloud-init-managed Netplan configurations may be regenerated by cloud-init. Understand how your system manages its network configuration before making permanent changes.

## 11. Why Static IP and DHCP Matter in DevOps

Networking configuration is important when managing Linux servers and cloud infrastructure.

DevOps engineers use this knowledge when:

- Configuring application servers.
- Managing database server connectivity.
- Setting up development and production environments.
- Configuring network interfaces.
- Troubleshooting server connectivity.
- Managing cloud virtual machines.

For example, a database server may need a stable internal IP address so that application servers can connect to it consistently.

Understanding DHCP and Static IP configuration helps DevOps engineers manage server networking effectively.

## Key Takeaways

- DHCP automatically assigns network configuration to devices.
- Static IP addresses are configured manually.
- Netplan is used to configure networking on Ubuntu.
- Netplan configuration files are stored in `/etc/netplan/`.
- `dhcp4: true` enables IPv4 DHCP.
- `dhcp4: false` disables IPv4 DHCP.
- `addresses` configures a static IP address.
- `routes` configures the default gateway.
- `nameservers` configures DNS servers.
- `netplan generate` validates and generates configuration.
- `netplan try` safely tests network changes.
- `netplan apply` applies network configuration.
- Always verify network connectivity after making changes.
