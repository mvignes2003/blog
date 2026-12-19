---
layout: post
title: "SSH Server and Client Setup"
date: 2026-12-19 12:10:00 +0000
categories: [DevOps, Linux Administration]
tags: [linux, ssh, security]
mermaid: true
---

In Linux, administrators often need to access servers remotely without sitting in front of the machine.

For example:

- Managing a cloud server from a laptop.
- Running commands on a remote Linux server.
- Troubleshooting server problems.
- Deploying applications to another machine.
- Managing production environments.

Linux provides a tool called **SSH** for secure remote access.

In this article, we will learn what SSH is, how to install an SSH server and client, and how to connect to a Linux server remotely.

## 1. What is SSH?

SSH stands for **Secure Shell**.

It is a network protocol used to securely connect to another computer over a network.

SSH allows users to:

- Access a remote Linux terminal.
- Execute commands on another server.
- Manage remote applications.
- Transfer files securely.
- Perform server administration.

For example, you can connect to an Ubuntu server from another computer using SSH.

## 2. Understanding SSH Server and SSH Client

SSH communication involves two main components.

**SSH Server**

The SSH server runs on the computer that you want to access.

It listens for incoming SSH connections and allows authorized users to log in.

On Linux, OpenSSH Server provides this functionality.

**SSH Client**

The SSH client runs on the computer from which you want to connect.

It sends connection requests to the remote SSH server.

For example:

- Ubuntu Server – SSH Server.
- Your Windows laptop using WSL – SSH Client.

### SSH Communication

```mermaid
flowchart LR
    A["Your Computer<br/>SSH Client"] -->|"SSH Connection"| B["Linux Server<br/>SSH Server"]
    B --> C["Remote Linux Terminal"]
```

The SSH client connects to the SSH server, and after successful authentication, you can execute commands on the remote system.

## 3. Understanding OpenSSH

**OpenSSH** stands for Open Secure Shell.

It is a widely used implementation of the SSH protocol.

It provides tools for secure remote access and file transfer.

Important OpenSSH components:

| Component | Purpose |
|---|---|
| `openssh-server` | Allows a computer to accept SSH connections |
| `openssh-client` | Allows a computer to connect to SSH servers |
| `sshd` | SSH server daemon process |
| `ssh` | SSH client command |
| `scp` | Secure file copy command |
| `sftp` | Secure file transfer command |

A daemon is a background process that provides a service.

## 4. Installing SSH Server on Ubuntu

First, we need to install the SSH server on the Linux machine that we want to access remotely.

Update the package information:

```bash
sudo apt update
```

Install OpenSSH Server:

```bash
sudo apt install openssh-server
```

This installs the SSH server components.

## 5. Checking SSH Server Status

After installation, check whether the SSH service is running.

```bash
sudo systemctl status ssh
```

If the service is running, you should see:

```text
Active: active (running)
```

The SSH service name on Ubuntu is commonly `ssh`.

### Start SSH Service

If the service is not running:

```bash
sudo systemctl start ssh
```

### Enable SSH at Boot

To start SSH automatically whenever the server boots:

```bash
sudo systemctl enable ssh
```

### Enable and Start Together

```bash
sudo systemctl enable --now ssh
```

### Restart SSH Service

```bash
sudo systemctl restart ssh
```

These commands help manage the SSH server.

## 6. Checking the SSH Port

By default, SSH listens on port `22`.

A port is a communication endpoint used by network services.

To check whether SSH is listening on port 22:

```bash
sudo ss -tlnp | grep ':22'
```

Example output:

```text
LISTEN 0 128 0.0.0.0:22 0.0.0.0:*
LISTEN 0 128 [::]:22 [::]:*
```

The output indicates that an SSH service is listening on port 22.

The exact output may differ depending on the server configuration.

## 7. Finding the Linux Server IP Address

Before connecting from another computer, we need the server's IP address.

Run:

```bash
ip addr
```

For a shorter output:

```bash
ip -br addr
```

Example:

```text
lo       UNKNOWN   127.0.0.1/8
ens33    UP        192.168.1.100/24
```

In this example:

```text
192.168.1.100
```

is the server's IP address.

Your actual IP address will be different.

You can also check the default route:

```bash
ip route
```

Make sure the server and client can communicate over the network.

## 8. Installing SSH Client

The computer from which you connect needs an SSH client.

On Ubuntu or Debian, install it using:

```bash
sudo apt update
sudo apt install openssh-client
```

To check whether SSH is available:

```bash
ssh -V
```

Example output:

```text
OpenSSH_9.x
```

The exact version depends on the installed package.

### SSH Client on Windows

Windows 10 and Windows 11 commonly include an OpenSSH client.

You can open PowerShell or Command Prompt and check:

```powershell
ssh -V
```

If you are using Ubuntu through WSL, you can use the Linux SSH client commands.

## 9. Connecting to a Linux Server Using SSH

Now let's connect from one computer to another.

The general SSH command is:

```bash
ssh username@server-ip
```

For example:

```bash
ssh vignesh@192.168.1.100
```

Here:

- `ssh` – Starts the SSH client.
- `vignesh` – Username on the remote server.
- `192.168.1.100` – IP address of the remote server.

Replace the username and IP address with your actual server details.

### First-Time Connection

When connecting to a server for the first time, SSH may display a message asking whether you trust the server's host key.

Example:

```text
The authenticity of host '192.168.1.100' can't be established.

Are you sure you want to continue connecting (yes/no/[fingerprint])?
```

SSH is asking you to verify the server's identity.

Compare the displayed fingerprint with the fingerprint obtained through a trusted method, such as the server console.

If it matches, enter:

```text
yes
```

The server's host key is then stored in the client's `known_hosts` file.

### Enter the Password

After accepting the host key, SSH asks for the remote user's password if password authentication is enabled.

Enter the password of the remote Linux account.

**Note:** The password characters will not appear while typing. This is normal.

After successful authentication, you will get a terminal session on the remote server.

## 10. Understanding the Remote Terminal

After connecting successfully, your terminal prompt may look like:

```text
vignesh@ubuntu-server:~$
```

This means you are now working inside the remote Linux server.

To verify the remote username:

```bash
whoami
```

To check the server hostname:

```bash
hostname
```

To check the server IP configuration:

```bash
ip -br addr
```

These commands execute on the remote machine, not your local computer.

### Disconnect from SSH

To close the remote session:

```bash
exit
```

You can also press:

```text
Ctrl + D
```

This returns you to your local terminal.

## 11. Connecting to SSH on a Different Port

SSH commonly uses port `22`.

However, an administrator may configure the SSH server to listen on another port.

To connect using a different port:

```bash
ssh -p 2222 vignesh@192.168.1.100
```

Here:

- `-p` specifies the port.
- `2222` is the example SSH port.

The SSH server must also be configured to listen on that port, and the firewall must allow it.

## 12. Copying Files Using SCP

SSH also supports secure file transfer through a command called `scp`.

`scp` stands for **Secure Copy Protocol**.

It allows files to be copied between local and remote computers over SSH.

### Copy a File from Local to Remote Server

```bash
scp example.txt vignesh@192.168.1.100:/home/vignesh/
```

This copies `example.txt` from the local computer to the remote server.

### Copy a File from Remote Server to Local Computer

```bash
scp vignesh@192.168.1.100:/home/vignesh/example.txt .
```

This copies the remote file into the current local directory.

Replace the username, IP address, and file paths with your actual values.

## 13. Troubleshooting SSH Connections

Sometimes, SSH connections may fail.

Let's understand common errors and how to investigate them.

### Problem 1: Connection Refused

Example:

```text
ssh: connect to host 192.168.1.100 port 22: Connection refused
```

Possible reasons:

- SSH server is not running.
- SSH is not listening on port 22.
- SSH is configured to use another port.

Check the SSH service on the server:

```bash
sudo systemctl status ssh
```

Check the listening port:

```bash
sudo ss -tlnp | grep ':22'
```

### Problem 2: Connection Timed Out

Example:

```text
ssh: connect to host 192.168.1.100 port 22: Connection timed out
```

Possible reasons:

- Server is unreachable.
- Firewall is blocking the connection.
- Network routing is incorrect.
- The server is powered off.

Check connectivity:

```bash
ping -c 4 192.168.1.100
```

Remember that some networks block ping requests, so a failed ping alone does not prove that SSH is unavailable.

### Problem 3: Permission Denied

Example:

```text
Permission denied
```

Possible reasons:

- Incorrect username.
- Incorrect password.
- Password authentication is disabled.
- The account is not allowed to log in through SSH.

Verify the username and authentication settings.

### Problem 4: Host Key Verification Failed

This may happen if the server's host key changes or the client has an outdated entry.

Do not blindly remove the old host key.

First, verify the new fingerprint through a trusted channel. If the change is legitimate, update the old entry using:

```bash
ssh-keygen -R 192.168.1.100
```

Then reconnect and verify the new fingerprint.

## 14. Basic SSH Security

SSH provides encrypted communication, but the server should still be configured securely.

Some important practices include:

- Use strong authentication.
- Keep OpenSSH updated.
- Avoid allowing unnecessary accounts to connect.
- Restrict SSH access using firewall rules.
- Use SSH keys for authentication.
- Avoid exposing SSH unnecessarily to the public internet.

We will learn SSH keys and secure remote access in the next article.

## 15. Why SSH Matters in DevOps

SSH is one of the most commonly used tools in Linux server administration.

DevOps engineers use SSH to:

- Connect to remote Linux servers.
- Manage cloud virtual machines.
- Troubleshoot production environments.
- Deploy applications.
- Execute remote commands.
- Transfer application files.

For example, after creating an AWS EC2 Linux instance, an administrator can connect to it using SSH.

Understanding SSH is an important step before learning cloud server management and application deployment.

## Key Takeaways

- SSH stands for Secure Shell.
- SSH provides secure remote access to Linux servers.
- OpenSSH provides SSH server and client tools.
- `openssh-server` allows a machine to accept SSH connections.
- `openssh-client` allows a machine to connect to SSH servers.
- `systemctl status ssh` checks SSH service status.
- SSH commonly uses port 22.
- `ssh username@server-ip` connects to a remote server.
- `scp` transfers files securely.
- SSH troubleshooting helps identify connection and authentication problems.
- SSH is essential for Linux administration and DevOps.
