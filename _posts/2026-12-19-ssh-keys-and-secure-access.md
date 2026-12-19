---
layout: post
title: "SSH Keys and Secure Remote Access"
date: 2026-12-19 12:15:00 +0000
categories: [DevOps, Linux Administration]
tags: [linux, ssh, keys, security]
mermaid: true
---

In the previous article, we learned how to connect to a Linux server using SSH.

One common way to authenticate an SSH connection is by entering a password.

However, administrators often use SSH keys to make remote access more secure and convenient.

SSH key authentication allows a user to connect to a remote server using a pair of cryptographic keys instead of relying on a password.

In this article, we will learn how SSH keys work, how to generate them, and how to configure secure remote access.

## 1. What are SSH Keys?

SSH keys are used to authenticate a user when connecting to a remote server.

An SSH key pair contains two keys:

- **Private Key** – Kept securely on your local computer.
- **Public Key** – Copied to the remote server.

Both keys work together to verify the user's identity.

The private key must never be shared with anyone.

The public key can be placed on the server.

### Understanding SSH Key Authentication

```mermaid
flowchart TD
    A["Local Computer"] --> B["Private Key"]
    C["Remote Linux Server"] --> D["Public Key"]
    B --> E["SSH Authentication"]
    D --> E
    E --> F["Access Granted"]
```

The SSH client uses the private key to prove its identity.

The server checks whether the corresponding public key is authorized for that user.

If authentication succeeds, the SSH connection is established.

## 2. Password Authentication vs SSH Key Authentication

There are two common SSH authentication methods.

| Feature | Password Authentication | SSH Key Authentication |
|---|---|---|
| Authentication | User password | Private and public key pair |
| Security | Depends on password strength and server settings | Strong cryptographic authentication |
| Login | Requires password entry | Can authenticate without entering account password |
| Management | Password management | Key management |
| Common Usage | Basic remote access | Server administration and automation |

SSH key authentication is commonly preferred for server administration and automated deployments.

However, SSH keys must be protected properly.

## 3. Understanding Public and Private Keys

When you generate an SSH key pair, two files are created.

For example:

```text
id_ed25519
id_ed25519.pub
```

**Private Key:**

```text
id_ed25519
```

- Stored on your local computer.
- Used during SSH authentication.
- Must be kept secret.
- Should not be uploaded to GitHub or shared with others.

**Public Key:**

```text
id_ed25519.pub
```

- Can be copied to the remote server.
- Used by the server to verify authentication.
- Can be shared with systems where you need access.

The `.pub` extension identifies the public key file.

## 4. Generating an SSH Key Pair

We can generate an SSH key pair using the `ssh-keygen` command.

Run this command on your local computer:

```bash
ssh-keygen -t ed25519 -C "your_email@example.com"
```

Explanation:

- `ssh-keygen` – Creates SSH keys.
- `-t ed25519` – Selects the Ed25519 key algorithm.
- `-C` – Adds a comment to identify the key.

After running the command, you may see:

```text
Enter file in which to save the key:
```

Press Enter to use the default location:

```text
~/.ssh/id_ed25519
```

Next, you will be asked to enter a passphrase.

A passphrase adds extra protection to the private key.

You can enter a passphrase or leave it empty.

After successful generation, two files will be created:

```text
~/.ssh/id_ed25519
~/.ssh/id_ed25519.pub
```

**Important:** Never share or upload your private key.

## 5. Understanding the SSH Directory

SSH stores user-specific keys and configuration files inside the `.ssh` directory.

The directory is usually located at:

```bash
~/.ssh/
```

To view its contents:

```bash
ls -la ~/.ssh/
```

You may see:

| File | Purpose |
|---|---|
| `id_ed25519` | Private key |
| `id_ed25519.pub` | Public key |
| `authorized_keys` | Public keys allowed to log in |
| `known_hosts` | Previously trusted server host keys |
| `config` | Optional SSH client configuration |

These files help manage SSH authentication and remote connections.

## 6. Copying the Public Key to the Server

After generating the key pair, we need to add the public key to the remote Linux server.

There are two common ways to do this.

### Method 1: Using ssh-copy-id

The `ssh-copy-id` command copies your public key to the remote user's authorized keys file.

Run this on your local computer:

```bash
ssh-copy-id username@server-ip
```

Example:

```bash
ssh-copy-id vignesh@192.168.1.100
```

You may be asked for the remote account password.

After successful authentication, the public key is added to:

```text
~/.ssh/authorized_keys
```

This path is on the remote server under the account you connected to.

**Note:** `ssh-copy-id` may not be installed by default on every operating system. You can use the manual method below if necessary.

### Method 2: Manually Copying the Public Key

First, display the public key on your local computer:

```bash
cat ~/.ssh/id_ed25519.pub
```

Copy the complete output.

Now connect to the remote Linux server using your existing authentication method.

Create the `.ssh` directory if it does not exist:

```bash
mkdir -p ~/.ssh
```

Set the directory permissions:

```bash
chmod 700 ~/.ssh
```

Open the authorized keys file:

```bash
nano ~/.ssh/authorized_keys
```

Paste your public key into a new line and save the file.

Set the file permissions:

```bash
chmod 600 ~/.ssh/authorized_keys
```

The server can now use this public key to authenticate the corresponding private key.

## 7. Connecting Using SSH Keys

After adding the public key to the server, connect using:

```bash
ssh username@server-ip
```

Example:

```bash
ssh vignesh@192.168.1.100
```

If the key is stored in the default location, SSH usually finds it automatically.

If you configured a passphrase, you may be asked to enter it.

If authentication succeeds, you can access the remote Linux terminal without entering the remote account password.

**Important:** SSH key authentication does not mean the private key is unnecessary during login. The SSH client still needs access to the private key.

## 8. Using a Custom SSH Key File

Sometimes, you may have multiple SSH keys for different servers.

You can specify which private key to use with the `-i` option.

Example:

```bash
ssh -i ~/.ssh/server_key username@server-ip
```

Here:

- `-i` specifies the private key file.
- `server_key` is the private key filename.
- `username` is the remote Linux account.
- `server-ip` is the remote server address.

This is useful when managing multiple Linux servers.

## 9. Understanding SSH Key Permissions

SSH checks file permissions to protect private keys and authentication files.

If a private key is accessible to other users, SSH may refuse to use it.

Set the private key permission:

```bash
chmod 600 ~/.ssh/id_ed25519
```

Set the SSH directory permission:

```bash
chmod 700 ~/.ssh
```

Set the authorized keys permission on the server:

```bash
chmod 600 ~/.ssh/authorized_keys
```

These permissions help protect SSH authentication files.

## 10. Using SSH Config for Easier Connections

When managing multiple servers, typing the complete SSH command every time can become inconvenient.

SSH provides a client configuration file:

```text
~/.ssh/config
```

Create or open the file:

```bash
nano ~/.ssh/config
```

Add the following example:

```text
Host myserver
    HostName 192.168.1.100
    User vignesh
    IdentityFile ~/.ssh/id_ed25519
```

Explanation:

- `Host` – A short name for the server.
- `HostName` – The actual server IP address or hostname.
- `User` – Remote username.
- `IdentityFile` – Private key used for authentication.

Save the file and set its permissions:

```bash
chmod 600 ~/.ssh/config
```

Now you can connect using:

```bash
ssh myserver
```

SSH reads the configuration and uses the specified connection details.

## 11. Disabling Password Authentication

After confirming that SSH key authentication works, an administrator may choose to disable password-based SSH login.

This reduces the risk of password-based login attempts.

**Important:** Do not disable password authentication until you have successfully tested key-based login in a separate SSH session.

On Ubuntu, SSH server configuration is commonly stored in:

```text
/etc/ssh/sshd_config
```

Open the configuration file:

```bash
sudo nano /etc/ssh/sshd_config
```

Find or configure:

```text
PasswordAuthentication no
PubkeyAuthentication yes
```

Some systems also use configuration files inside:

```text
/etc/ssh/sshd_config.d/
```

Check the effective SSH configuration before making changes.

Validate the configuration:

```bash
sudo sshd -t
```

If there are no errors, restart SSH:

```bash
sudo systemctl restart ssh
```

Open a new terminal and test SSH key authentication before closing your existing session.

**Warning:** Incorrect SSH configuration can prevent remote login. Keep console access or another recovery method available.

## 12. Understanding known_hosts

When you connect to an SSH server for the first time, SSH asks you to verify its host key.

After accepting the key, SSH stores it in:

```text
~/.ssh/known_hosts
```

This helps the client identify the server during future connections.

If the server's host key changes, SSH may show a warning.

Example:

```text
WARNING: REMOTE HOST IDENTIFICATION HAS CHANGED!
```

This could happen because:

- The server was reinstalled.
- Its SSH host keys were regenerated.
- The server IP now points to a different machine.
- Someone may be intercepting the connection.

Never ignore this warning without investigating.

After verifying that the server's identity has legitimately changed, you can remove the old entry:

```bash
ssh-keygen -R 192.168.1.100
```

Then reconnect and verify the new host key fingerprint.

## 13. SSH Security Best Practices

When managing Linux servers, follow these practices:

- Use strong SSH key authentication.
- Protect private keys with suitable permissions.
- Use a passphrase for private keys.
- Do not share private keys.
- Remove public keys that are no longer required.
- Restrict SSH access to authorized users.
- Keep OpenSSH updated.
- Verify host key changes before accepting them.
- Keep an alternative recovery method when changing SSH settings.

These practices help protect remote server access.

## 14. Why SSH Keys Matter in DevOps

SSH key authentication is widely used in DevOps environments.

It helps when:

- Connecting to cloud servers.
- Managing multiple Linux servers.
- Deploying applications remotely.
- Automating server administration.
- Configuring Git access using SSH.
- Building deployment pipelines.

For example, a deployment system may use SSH keys to authenticate with a remote server before deploying an application.

Understanding SSH keys is an important foundation for secure server administration and automation.

## Key Takeaways

- SSH keys provide cryptographic authentication for remote access.
- An SSH key pair contains a private key and a public key.
- The private key must remain secret.
- The public key is stored on the remote server.
- `ssh-keygen` generates SSH key pairs.
- `ssh-copy-id` copies public keys to a remote server.
- `authorized_keys` stores public keys allowed to authenticate.
- `ssh -i` specifies a private key.
- `~/.ssh/config` simplifies SSH connections.
- `known_hosts` stores trusted server host keys.
- Password authentication can be disabled after testing key authentication.
- Secure SSH configuration is important for DevOps and Linux administration.
