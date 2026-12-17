---
layout: post
title: "Linux Users and Groups"
date: 2026-12-17 11:00:00 +0000
categories: [DevOps, Linux Administration]
tags: [linux, users, groups]
mermaid: true
---

Linux is a multi-user operating system. This means multiple users can access and use the same Linux system.

But every user should not have access to everything.

For example, a normal user should not be able to change important system files without permission.

Linux manages this using **Users and Groups**.

Let's understand how they work.

## 1. What Is a User in Linux?

A **user** is an account that allows a person or a service to access a Linux system.

Each user has a separate identity and can have different permissions.

For example, a Linux server may have these users:

- `vignesh` – Regular user account.
- `admin` – Another user account.
- `www-data` – User commonly used by web services on Ubuntu.

Each user has a unique User ID (UID).

A UID is a number Linux uses to identify a user internally.

You can check your current username using:

```bash
whoami
```

Example output:

```text
vignesh
```

To see your user ID and group information:

```bash
id
```

Example output:

```text
uid=1000(vignesh) gid=1000(vignesh) groups=1000(vignesh),27(sudo)
```

Here:

- `uid=1000` – Your User ID.
- `gid=1000` – Your primary Group ID.
- `groups` – Groups your user belongs to.
- `sudo` – A group that allows authorized administrative access.

Your actual output may be different.

## 2. Types of Linux Users

Linux generally has different types of user accounts based on their purpose.

### Regular Users

Regular users are created for people who need to access the Linux system.

For example:

```text
vignesh
admin
developer
```

They normally have limited permissions and cannot directly modify protected system files.

### Root User

The **root user** is the administrator account in Linux.

It has full control over the system.

The root user can:

- Install and remove software.
- Create and delete user accounts.
- Change system configurations.
- Manage files and permissions.
- Control system services.

The root user has a User ID of `0`.

You can check the root user's information using:

```bash
id root
```

### System Users

System users are accounts created to run services and applications.

For example:

- `www-data` – Commonly used by web servers on Ubuntu.
- `mysql` – Commonly used by MySQL services.
- `sshd` – Used by SSH-related system processes on some Linux systems.

These accounts help services run with their own permissions instead of using the root account.

This improves system security.

## 3. What Is a Group in Linux?

A **group** is a collection of users.

Groups help Linux manage permissions for multiple users together.

For example, imagine a development team has three users:

```text
vignesh
arun
kumar
```

Instead of giving permissions to each user separately, we can place them in one group called `developers`.

Then permissions can be assigned to that group.

This makes user access management easier.

Each group has a unique Group ID (GID).

A GID is a number Linux uses to identify a group.

You can check your groups using:

```bash
groups
```

Example output:

```text
vignesh sudo developers
```

This shows the groups your current user belongs to.

## 4. How Users and Groups Work Together

Linux uses users and groups to control access to files and directories.

For example, imagine a development team with three users.

```mermaid
flowchart TB
    A["Linux System"]
    A --> B["Users"]
    A --> C["Groups"]

    B --> B1["vignesh"]
    B --> B2["arun"]
    B --> B3["kumar"]

    C --> D["developers"]
    D --> B1
    D --> B2
    D --> B3
```

Here, all three users belong to the `developers` group.

When permissions are assigned to this group, its members can receive the same level of access.

This avoids managing permissions for every user separately.

## 5. How Linux Stores User Information

Linux stores user and group information in specific system files.

Let's understand the important files.

### `/etc/passwd`

This file stores basic information about Linux user accounts.

You can view it using:

```bash
cat /etc/passwd
```

Example entry:

```text
vignesh:x:1000:1000:Vignesh:/home/vignesh:/bin/bash
```

Let's understand its fields:

| Field | Meaning |
|---|---|
| `vignesh` | Username |
| `x` | Password information is stored separately |
| `1000` | User ID (UID) |
| `1000` | Primary Group ID (GID) |
| `Vignesh` | User information or description |
| `/home/vignesh` | Home directory |
| `/bin/bash` | Login shell |

The home directory is the personal directory assigned to a user.

The login shell is the program that provides a command-line interface after login.

### `/etc/shadow`

This file stores password-related information for user accounts, including password hashes.

A password hash is a protected representation of a password.

You can check whether this file exists using:

```bash
ls -l /etc/shadow
```

Only root and appropriately privileged processes can normally read its contents.

Avoid displaying or sharing its contents.

### `/etc/group`

This file stores Linux group information.

You can view it using:

```bash
cat /etc/group
```

Example entry:

```text
developers:x:1002:vignesh,arun,kumar
```

Here:

- `developers` – Group name.
- `x` – Password placeholder.
- `1002` – Group ID (GID).
- `vignesh,arun,kumar` – Members listed in this entry.

## 6. Useful Commands to Check Users and Groups

Linux provides simple commands to view user and group information.

| Command | Purpose |
|---|---|
| `whoami` | Displays the current username |
| `id` | Displays UID, GID, and group information |
| `id username` | Displays information about a specific user |
| `groups` | Displays groups of the current user |
| `groups username` | Displays groups of a specific user |
| `who` | Displays users currently logged in |
| `getent passwd` | Displays user account entries |
| `getent group` | Displays group entries |

For example:

```bash
id vignesh
```

Displays the UID, primary GID, and supplementary groups of `vignesh`.

```bash
groups vignesh
```

Displays the groups associated with that user.

## 7. Primary Group vs Supplementary Groups

A Linux user can belong to multiple groups.

There are two important group types.

**Primary Group**

Every user has one primary group.

It is the default group associated with files created by that user, unless another group is specified.

**Supplementary Groups**

A user can also belong to additional groups.

These groups provide extra permissions and access.

For example:

```text
Username: vignesh
Primary Group: vignesh
Supplementary Groups: sudo, developers
```

Here, `vignesh` is the primary group, while `sudo` and `developers` are supplementary groups.

## 8. Why Users and Groups Matter in DevOps

Users and groups are important when managing Linux servers and applications.

DevOps engineers use them to:

- Create accounts for developers and administrators.
- Manage access to application files.
- Give services their own user accounts.
- Control access to shared directories.
- Improve server security.
- Prevent unauthorized access to important files.

For example, a web server may run using a dedicated service account instead of running everything as root.

This helps limit the damage if the application is compromised.

## 9. Key Takeaways

- Linux supports multiple users on the same system.
- Every user has a unique User ID (UID).
- Every group has a unique Group ID (GID).
- Root is the administrator account with UID `0`.
- System users are used to run services and applications.
- Groups help manage permissions for multiple users.
- `/etc/passwd` stores basic user account information.
- `/etc/shadow` stores password-related information.
- `/etc/group` stores group information.
- `whoami`, `id`, and `groups` are useful commands for checking users and groups.
