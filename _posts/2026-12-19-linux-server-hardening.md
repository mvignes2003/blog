---
layout: post
title: "Linux Server Hardening"
date: 2026-12-19 12:30:00 +0000
categories: [DevOps, Linux Administration]
tags: [linux, security, hardening]
mermaid: true
---

A Linux server may store important files, run applications, manage databases, and provide services to users.

Because servers are connected to networks, they may face security threats such as unauthorized access, malware, and attacks.

**Linux Server Hardening** means improving the security of a Linux server by reducing unnecessary access and protecting its services, files, and network connections.

In this article, we will learn how to secure a Linux server using practical commands.

## 1. What Is Linux Server Hardening?

Linux Server Hardening is the process of making a Linux server more secure.

It involves:

- Keeping the operating system updated.
- Using strong passwords.
- Controlling user access.
- Securing SSH connections.
- Configuring firewall rules.
- Managing file permissions.
- Disabling unnecessary services.
- Monitoring system logs.
- Maintaining backups.

The main goal is to reduce security risks and prevent unauthorized access.

### Basic Server Hardening Flow

```mermaid
flowchart TD
    A["Linux Server"] --> B["Install Security Updates"]
    B --> C["Secure User Accounts"]
    C --> D["Protect SSH Access"]
    D --> E["Configure Firewall"]
    E --> F["Manage Permissions"]
    F --> G["Disable Unnecessary Services"]
    G --> H["Monitor Logs and Backups"]
    H --> I["More Secure Server"]
```

## 2. Why Is Server Security Important?

Imagine that you are running a web application on a Linux server.

The server may contain:

- Application source code.
- Database information.
- User accounts.
- Configuration files.
- Important business data.

If an unauthorized person gains access, they may steal information, modify files, or interrupt the application.

Server hardening helps protect:

- **Confidentiality** – Prevent unauthorized people from accessing information.
- **Integrity** – Prevent unauthorized changes to files and data.
- **Availability** – Keep services available to authorized users.

These three principles are commonly known as the **CIA Triad**.

## 3. Keep the System Updated

Operating systems and installed applications receive updates to fix bugs and security vulnerabilities.

A server running outdated software may contain known security weaknesses.

On Ubuntu, use APT to update the system.

### Update Package Information

```bash
sudo apt update
```

This checks the latest package information from configured repositories.

### Install Available Updates

```bash
sudo apt upgrade
```

This installs available package updates.

### Check Available Security Updates

```bash
sudo apt list --upgradable
```

Regular updates are an important part of server security.

**Note:** On production servers, plan updates carefully and test important application compatibility before applying major changes.

## 4. Manage Users and Access

Not every user should have full access to a Linux server.

Give users only the permissions they need.

This security principle is called **Least Privilege**.

### Check Current User

```bash
whoami
```

### View User Information

```bash
id
```

### List Logged-In Users

```bash
who
```

### Check Sudo Permissions

```bash
sudo -l
```

This displays the commands the current user is allowed to run with sudo.

### Lock an Unused User Account

```bash
sudo passwd -l username
```

Replace `username` with the actual account name.

This locks password-based authentication for that account. It does not necessarily block SSH key access or every other authentication method.

Avoid using shared administrator accounts. Each administrator should have an individual account.

## 5. Secure SSH Access

SSH allows administrators to connect to a Linux server remotely.

If SSH is not properly secured, unauthorized users may attempt to access the server.

### Check SSH Service

```bash
sudo systemctl status ssh
```

### Use SSH Key Authentication

SSH keys provide a more secure way to authenticate users without entering a password for every connection.

Generate an SSH key on your client machine:

```bash
ssh-keygen -t ed25519
```

Copy the public key to the server:

```bash
ssh-copy-id username@server-ip
```

Connect to the server:

```bash
ssh username@server-ip
```

### Disable Password Authentication

After confirming that SSH key authentication works, you can consider disabling password-based SSH login.

Open the SSH server configuration:

```bash
sudo nano /etc/ssh/sshd_config
```

Set the following options:

```text
PubkeyAuthentication yes
PasswordAuthentication no
```

Check the configuration:

```bash
sudo sshd -t
```

If there are no errors, reload the SSH service:

```bash
sudo systemctl reload ssh
```

**Important:**

- Test SSH key login in a new terminal before closing your existing session.
- Keep an alternative console or recovery method available.
- Do not disable password authentication until key-based access is confirmed.
- Some systems use additional SSH configuration files, so verify the effective settings.

## 6. Configure Firewall Rules

A firewall controls incoming and outgoing network traffic.

It helps prevent unnecessary network connections.

On Ubuntu, UFW provides a simple way to manage firewall rules.

### Check Firewall Status

```bash
sudo ufw status verbose
```

### Allow SSH

```bash
sudo ufw allow OpenSSH
```

### Allow HTTP and HTTPS

```bash
sudo ufw allow 80/tcp
sudo ufw allow 443/tcp
```

### Enable Firewall

```bash
sudo ufw enable
```

### Check Firewall Rules

```bash
sudo ufw status numbered
```

For example, a web server may need only:

- SSH – Port 22
- HTTP – Port 80
- HTTPS – Port 443

Other ports should not be exposed unless the application requires them.

**Important:** Always allow and verify SSH access before enabling a firewall on a remote server.

## 7. Manage File and Directory Permissions

Linux permissions control who can read, write, and execute files.

Incorrect permissions may expose important files to unauthorized users.

### Check File Permissions

```bash
ls -l
```

Example:

```text
-rw-r--r-- 1 vignesh developers 1200 app.conf
```

This shows the file owner, group, and permission details.

### Change File Permissions

```bash
chmod 644 app.conf
```

This gives:

- Owner – Read and write.
- Group – Read only.
- Others – Read only.

### Restrict Private Files

```bash
chmod 600 private.key
```

Only the file owner can read and write this file.

### Change File Ownership

```bash
sudo chown username:groupname app.conf
```

Always give files and directories only the permissions required by the application.

Avoid giving unnecessary `777` permissions.

## 8. Disable Unnecessary Services

Linux servers may run several background services.

Some services may not be required for your application.

Keeping unnecessary services running can increase the system's attack surface.

### List Running Services

```bash
systemctl list-units --type=service --state=running
```

### Check a Service

```bash
sudo systemctl status apache2
```

### Stop an Unnecessary Service

```bash
sudo systemctl stop apache2
```

### Disable Automatic Startup

```bash
sudo systemctl disable apache2
```

**Important:** Do not stop or disable services without understanding their purpose.

Some services may be required by the operating system or other applications.

## 9. Monitor Logs and Login Activity

System logs help administrators understand what is happening inside a Linux server.

They can help identify:

- Failed login attempts.
- Service failures.
- Unexpected system behaviour.
- Security-related events.

### View System Logs

```bash
sudo journalctl
```

### View SSH Service Logs

```bash
sudo journalctl -u ssh
```

### View Recent SSH Logs

```bash
sudo journalctl -u ssh -n 50
```

### Monitor SSH Logs Live

```bash
sudo journalctl -u ssh -f
```

### Check Login History

```bash
last
```

### Check Failed Login Attempts

On Ubuntu systems that maintain the relevant authentication log:

```bash
sudo grep "Failed password" /var/log/auth.log
```

Monitoring logs regularly helps detect suspicious activity.

## 10. Protect Against Repeated Login Attempts

Attackers may repeatedly try different passwords to gain access to a server.

This type of attack is called a **Brute Force Attack**.

One tool that can help protect Linux servers is **Fail2ban**.

Fail2ban monitors selected log files and can temporarily block IP addresses that generate repeated failed authentication attempts.

### Install Fail2ban

```bash
sudo apt update
sudo apt install fail2ban
```

### Check Service Status

```bash
sudo systemctl status fail2ban
```

### Check SSH Protection

```bash
sudo fail2ban-client status sshd
```

The SSH jail must be enabled and configured for this command to show its status.

Fail2ban is an additional security layer. It does not replace strong authentication, SSH configuration, or firewall rules.

## 11. Maintain Regular Backups

Security is not only about preventing attacks.

It is also important to recover data when something goes wrong.

A server may experience:

- Accidental file deletion.
- Hardware failure.
- Application errors.
- Security incidents.
- Database corruption.

Regular backups help recover important information.

### Example: Create a Backup Using tar

```bash
tar -czf website-backup.tar.gz /var/www/html
```

This creates a compressed archive of the website directory.

### Check Backup File

```bash
ls -lh website-backup.tar.gz
```

Store backups in a separate location rather than keeping the only copy on the same server.

Regularly test the restore process to confirm that backups are usable.

## 12. Linux Server Security Checklist

Use this checklist when reviewing a Linux server.

- [ ] Keep the operating system and applications updated.
- [ ] Use individual user accounts.
- [ ] Apply least-privilege permissions.
- [ ] Secure SSH authentication.
- [ ] Configure firewall rules.
- [ ] Remove unnecessary services.
- [ ] Avoid unnecessary open ports.
- [ ] Monitor system and authentication logs.
- [ ] Use additional protection against repeated login attempts.
- [ ] Maintain regular backups.
- [ ] Test backup restoration.
- [ ] Review security settings regularly.

## 13. Why Is Linux Server Hardening Important in DevOps?

DevOps engineers work with application servers, cloud infrastructure, containers, and deployment environments.

Security must be considered throughout the application lifecycle.

For example:

When deploying an application to an AWS EC2 Linux server, a DevOps engineer should:

1. Keep the operating system updated.
2. Configure secure SSH access.
3. Allow only required network ports.
4. Create appropriate user accounts.
5. Apply correct file permissions.
6. Monitor logs and system activity.
7. Maintain backups.

These practices help protect application environments and reduce security risks.

## Key Takeaways

- Linux Server Hardening improves server security.
- Regular updates help fix known security vulnerabilities.
- Least privilege limits unnecessary user access.
- SSH keys help secure remote login.
- Firewalls control network traffic.
- Correct file permissions protect important files.
- Unnecessary services should be disabled carefully.
- Logs help identify suspicious activities.
- Backups help recover important data.

Server security is an ongoing process. Regular monitoring, updates, and security reviews help keep Linux servers protected.
