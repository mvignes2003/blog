---
layout: post
title: "User and Group Management Commands"
date: 2026-12-17 11:05:00 +0000
categories: [DevOps, Linux Administration]
tags: [linux, users, groups, commands]
mermaid: true
---

In Linux, users and groups help administrators manage who can access the system and its files.

In the previous article, we learned about Linux users and groups.

Now, let's learn how to create, modify, manage, and delete users and groups using Linux commands.

Most of these commands require administrator permissions, so we use `sudo`.

## 1. Creating Users

A user account allows a person or application to access a Linux system.

We can create a new user using the `adduser` command.

```bash
sudo adduser developer1
```

This command:

- Creates a user named `developer1`.
- Creates a home directory at `/home/developer1`.
- Asks you to set a password.
- Creates the user's account information.

**Note:** Ubuntu provides `adduser` as a beginner-friendly command because it guides you through the account creation process.

We can also use the `useradd` command.

```bash
sudo useradd -m developer2
```

Here, `-m` creates a home directory for the new user.

Without `-m`, `useradd` may create the account without creating a home directory.

## 2. Changing User Passwords

Every Linux user can have a password to authenticate their account.

We use the `passwd` command to set or change a password.

To set a password for another user:

```bash
sudo passwd developer1
```

To change your own password:

```bash
passwd
```

Linux asks you to enter the new password and confirm it.

**Note:** Linux does not display characters while typing a password. This is normal and helps protect your password from being seen on the screen.

## 3. Creating Groups

A group allows multiple users to share the same access permissions.

For example, developers working on the same application can belong to a group named `developers`.

To create a group:

```bash
sudo groupadd developers
```

To check whether the group exists:

```bash
getent group developers
```

This displays the group information if it exists.

## 4. Adding Users to Groups

After creating a group, we can add users to it.

We use the `usermod` command to modify an existing user account.

```bash
sudo usermod -aG developers developer1
```

Let's understand the options:

| Option | Meaning |
|---|---|
| `usermod` | Modify a user account |
| `-a` | Append to existing groups |
| `-G` | Specify supplementary groups |
| `developers` | Group name |
| `developer1` | Username |

**Important:** Always use `-aG` when adding a supplementary group.

Using `-G` without `-a` can replace the user's existing supplementary group memberships.

To verify the group membership:

```bash
groups developer1
```

## 5. Removing Users from Groups

Sometimes, a user no longer needs access to a particular group.

We can remove a user from a supplementary group using `gpasswd`.

```bash
sudo gpasswd -d developer1 developers
```

This removes `developer1` from the `developers` group.

To verify:

```bash
groups developer1
```

**Note:** This command removes the supplementary group membership. It does not delete the user account.

## 6. Deleting Users

When a user no longer needs access to the system, an administrator can delete their account.

To delete a user:

```bash
sudo userdel developer1
```

This removes the user account but normally leaves the user's home directory behind.

To delete the account along with its home directory:

```bash
sudo userdel -r developer1
```

The `-r` option also removes the user's mail spool when applicable.

**Warning:** Deleting a home directory removes its files and personal data. Always check and back up important files before using `-r`.

## 7. Deleting Groups

When a group is no longer required, we can delete it using `groupdel`.

```bash
sudo groupdel developers
```

**Important:** Linux normally does not allow deleting a group that is still being used as the primary group of an existing user.

Before deleting a group, check its membership and ensure no user still has it as their primary group.

## 8. Checking User and Group Information

Linux provides useful commands to verify user accounts and group memberships.

**Check user information:**

```bash
id developer1
```

Displays the user's UID, primary GID, and supplementary groups.

**Check group membership:**

```bash
groups developer1
```

Displays the groups to which the user belongs.

**Check user account details:**

```bash
getent passwd developer1
```

Displays the user's account information from the system's account database.

**Check group details:**

```bash
getent group developers
```

Displays information about the specified group.

**Note:** When group membership changes, an existing login session may not immediately reflect the changes. Log out and log in again to refresh the session.

## 9. Understanding a User Management Workflow

Let's understand how an administrator creates a developer account and gives access through a group.

```bash
# Step 1: Create a user
sudo adduser developer1

# Step 2: Create a group
sudo groupadd developers

# Step 3: Add the user to the group
sudo usermod -aG developers developer1

# Step 4: Check user information
id developer1

# Step 5: Check group membership
groups developer1
```

This is a simple example of managing users and groups on a Linux server.

Use a test account when practising. Avoid experimenting with your main account or built-in system accounts.

## 10. Why Is User Management Important in DevOps?

DevOps engineers regularly work with Linux servers where multiple developers, administrators, and applications may need access.

User and group management helps to:

- Create separate accounts for different users.
- Give access to users through groups.
- Manage permissions for application files.
- Remove accounts that are no longer needed.
- Improve server security.

For example, a development team can use a shared Linux group to manage access to application files instead of giving every user separate permissions.

## Key Takeaways

- `adduser` and `useradd` create Linux user accounts.
- `passwd` sets or changes user passwords.
- `groupadd` creates a new group.
- `usermod -aG` adds a user to a supplementary group.
- `gpasswd -d` removes a user from a supplementary group.
- `userdel` deletes a user account.
- `groupdel` deletes a group.
- `id`, `groups`, and `getent` help check user and group information.

Understanding these commands is an important step in managing Linux users, access, and server security.
