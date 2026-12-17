---
layout: post
title: "Root, sudo & sudoers"
date: 2026-12-17 11:20:00 +0000
categories: [DevOps, Linux Administration]
tags: [linux, root, sudo, sudoers]
mermaid: true
---

In Linux, some tasks require special permissions.

For example:

- Installing software.
- Creating system users.
- Changing system configuration.
- Managing services.
- Updating system packages.

A normal user cannot perform every system-level task.

Linux provides a special account called **root** and a command called **sudo** to manage these tasks.

Let's understand how they work.

## 1. What is the Root User?

The **root user** is the administrator account in Linux.

It has the highest level of permission and can perform almost any operation on the system.

For example, the root user can:

- Create and delete users.
- Install and remove software.
- Modify system files.
- Manage services.
- Change file permissions.
- Configure network settings.

The root user always has a User ID (UID) of `0`.

To check your current user:

```bash
whoami
```

To check the root user's information:

```bash
id root
```

Example output:

```text
uid=0(root) gid=0(root) groups=0(root)
```

This confirms that root has UID `0`.

## 2. Understanding Root Privileges

Root privileges mean having administrator-level permission to manage the Linux system.

A normal user may not be allowed to modify important system files.

For example:

```bash
touch /etc/test-file
```

A normal user will usually receive a permission denied error because `/etc` contains system configuration files.

But the root user can create the file.

This is why Linux separates normal user permissions from administrator permissions.

## 3. What is sudo?

`sudo` stands for **Superuser Do**.

It allows an authorized user to execute a command with elevated privileges.

Instead of logging in as root, you can use `sudo` before a command.

Example:

```bash
sudo apt update
```

Here:

- `sudo` requests elevated privileges.
- `apt update` checks for available package updates.

Linux may ask for your own user password to verify your identity.

**Important:** Using `sudo` does not permanently turn your normal account into the root user. It grants elevated permission for the requested command.

## 4. Running Commands with sudo

Let's look at some common commands that require administrator privileges.

**Update package information:**

```bash
sudo apt update
```

**Install a package:**

```bash
sudo apt install nginx
```

**Create a new user:**

```bash
sudo adduser developer
```

**Restart a service:**

```bash
sudo systemctl restart nginx
```

**Edit a system configuration file:**

```bash
sudo nano /etc/hostname
```

In these examples, `sudo` allows an authorized user to perform administrative operations.

## 5. Switching Users with su

The `su` command stands for **Switch User**.

It allows you to switch from your current account to another user account.

To switch to root:

```bash
su
```

This asks for the root account password.

To switch to another user:

```bash
su developer
```

To switch to root with a login shell:

```bash
su -
```

A login shell loads the target user's login environment.

To return to your previous user:

```bash
exit
```

**Note:** On Ubuntu, the root account is commonly locked by default. Therefore, `su` may not work unless root access has been configured.

## 6. Using sudo -i for a Root Shell

Sometimes, you may need to run several administrative commands.

Instead of typing `sudo` before every command, you can open a root login shell.

```bash
sudo -i
```

Now check the current user:

```bash
whoami
```

Output:

```text
root
```

You are now working as root.

To return to your normal account:

```bash
exit
```

**Important:** Be careful when working inside a root shell. Commands executed there have full administrative privileges.

## 7. Understanding the sudoers File

Linux uses a configuration file called `/etc/sudoers` to control who can use `sudo` and which commands they can execute.

To view the file:

```bash
sudo cat /etc/sudoers
```

You may see a rule like this:

```text
root ALL=(ALL:ALL) ALL
```

This means:

- `root` – The user receiving permission.
- First `ALL` – Applies to all hosts.
- `(ALL:ALL)` – Can run commands as any user and group.
- Final `ALL` – Can run any command.

On Ubuntu, members of the `sudo` group are commonly allowed to use administrative commands.

You may see this rule:

```text
%sudo ALL=(ALL:ALL) ALL
```

The `%` symbol indicates that `sudo` is a group rule.

It means members of the `sudo` group can run commands with elevated privileges.

## 8. Editing sudoers Safely with visudo

If you want to modify sudo permissions, Linux provides a command called `visudo`.

It safely edits the sudoers configuration and checks for syntax errors before saving.

Run:

```bash
sudo visudo
```

This opens the sudoers file in an editor.

For example, you may add a rule like:

```text
developer ALL=(ALL:ALL) ALL
```

This allows the user `developer` to run any command with elevated privileges.

To save and exit, follow the instructions shown by the editor.

**Important:** Do not edit `/etc/sudoers` directly using a normal text editor. A syntax error can break sudo access. Always use `visudo`.

Additional sudo configuration files can be stored in:

```text
/etc/sudoers.d/
```

## 9. Checking sudo Permissions

You can check which groups your account belongs to:

```bash
groups
```

On Ubuntu, you may see:

```text
vignesh adm sudo
```

This indicates that your account belongs to the `sudo` group.

To see which commands your current user can execute through sudo:

```bash
sudo -l
```

This displays the sudo permissions configured for your account.

## 10. Root vs sudo

| Root | sudo |
|---|---|
| Special administrator account | Command used to request elevated privileges |
| Has UID 0 | Uses permissions defined by sudo policy |
| Can perform system-level operations | Allows authorized users to perform permitted operations |
| Can provide a full root shell | Usually runs a specific command with elevated privileges |

**Simple example:**

- Root is the administrator account.
- sudo is a way for an authorized user to perform administrative tasks without logging in as root.

## 11. Why Root Access Matters in DevOps

Root and sudo permissions are important when managing Linux servers.

A DevOps engineer may need administrator permissions to:

- Install and configure server software.
- Manage application services.
- Configure firewall rules.
- Manage users and permissions.
- Update system packages.
- Configure server security.

For security, use administrator privileges only when required.

This principle is called **Least Privilege**.

It means giving users only the permissions they need to perform their tasks.

## Key Takeaways

- Root is the main administrator account in Linux.
- Root has UID `0`.
- sudo allows authorized users to execute commands with elevated privileges.
- su switches to another user account.
- sudo -i opens a root login shell.
- `/etc/sudoers` controls sudo permissions.
- `visudo` safely edits sudoers configuration.
- Use root privileges carefully to protect the system.
