---
layout: post
title: "SUID, SGID & Sticky Bit"
date: 2026-12-17 11:15:00 +0000
categories: [DevOps, Linux Administration]
tags: [linux, permissions, suid, sgid, sticky-bit, security]
mermaid: true
---

In Linux, normal permissions control who can read, write, and execute files.

But sometimes, a system needs additional permission rules.

For example:

- A program may need to run with the file owner's permissions.
- Files created inside a shared directory may need to belong to the directory's group.
- Users sharing a directory should not be able to delete each other's files.

Linux provides three special permissions for these situations:

1. SUID – Set User ID
2. SGID – Set Group ID
3. Sticky Bit

Let's understand each one.

## 1. Understanding Special Permissions

Linux has three special permission types:

| Permission | Full Form | Purpose |
|---|---|---|
| SUID | Set User ID | Runs an executable with the file owner's effective user ID |
| SGID | Set Group ID | Runs an executable with the file group's effective group ID, or enables group inheritance on directories |
| Sticky Bit | Sticky Bit | Restricts deletion and renaming of files inside shared directories |

These permissions add extra behavior to normal Linux permissions.

## 2. SUID – Set User ID

SUID allows an executable program to run with the effective user ID of its file owner.

Normally, a program runs with the permissions of the user who starts it.

With SUID enabled, the program uses the file owner's effective user ID while it runs.

### Example: passwd Command

Linux provides a program called `passwd`.

Users use this command to change their own passwords.

```bash
passwd
```

Password information is stored securely in:

```text
/etc/shadow
```

Normal users cannot directly modify this protected file.

However, the `passwd` program needs permission to update password information.

On many Linux systems, the `passwd` executable has SUID enabled.

Check it using:

```bash
ls -l /usr/bin/passwd
```

Example output:

```text
-rwsr-xr-x 1 root root 68208 Dec 17 10:00 /usr/bin/passwd
```

Notice the `s` in the owner's execute position.

This indicates that SUID is enabled.

Here, the file owner is `root`, so the program runs with root's effective user ID.

### How SUID Works

```mermaid
flowchart TD
    A["Normal User"] --> B["Runs passwd command"]
    B --> C["SUID is enabled"]
    C --> D["Uses file owner's effective UID"]
    D --> E["passwd updates password information"]
    E --> F["Password changed successfully"]

    style C fill:#fff3cd,stroke:#d39e00,color:#333
    style F fill:#d1e7dd,stroke:#198754,color:#333
```

**Important:** SUID does not give a user permanent root access. It applies to the execution of that specific program.

**Note:** Linux generally ignores the SUID bit on executable scripts. SUID is mainly used with trusted executable programs.

## 3. SGID – Set Group ID

SGID behaves differently depending on whether it is applied to an executable file or a directory.

### SGID on Executable Files

When SGID is enabled on an executable file, the program runs with the effective group ID of the file's group.

This allows the program to access resources associated with that group, subject to other security restrictions.

### SGID on Directories

When SGID is enabled on a directory:

- Newly created files inherit the directory's group.
- Newly created subdirectories also inherit the directory's group.
- This helps multiple users work with shared files.

This is especially useful when multiple developers work on the same project.

### Example: Shared Project Directory

Imagine two developers working on the same project:

- `developer1`
- `developer2`

Both users belong to the `developers` group.

Create a shared directory:

```bash
sudo mkdir /shared-project
sudo chown root:developers /shared-project
sudo chmod 2770 /shared-project
```

Here:

- `2` enables SGID.
- `770` gives full permissions to the owner and group.
- Others get no permissions.

Check the directory:

```bash
ls -ld /shared-project
```

Example output:

```text
drwxrws--- 2 root developers 4096 Dec 17 10:00 /shared-project
```

Notice the `s` in the group's execute position.

When a user creates a file inside this directory, the file inherits the directory's group.

### How SGID Works

```mermaid
flowchart TD
    A["Shared Project Directory"] --> B["Group: developers"]
    B --> C["SGID Enabled"]

    C --> D["developer1 creates a file"]
    C --> E["developer2 creates a file"]

    D --> F["file1.txt"]
    E --> G["file2.txt"]

    F --> H["Group: developers"]
    G --> I["Group: developers"]

    style C fill:#fff3cd,stroke:#d39e00,color:#333
    style H fill:#d1e7dd,stroke:#198754,color:#333
    style I fill:#d1e7dd,stroke:#198754,color:#333
```

This makes shared project access easier to manage.

**Note:** SGID helps maintain shared group ownership. Users still need appropriate directory and file permissions to access or modify the files.

## 4. Sticky Bit

The Sticky Bit is mainly used on shared directories.

It prevents ordinary users from deleting or renaming files owned by other users inside that directory.

Even if multiple users have write permission on the directory, the Sticky Bit restricts who can delete or rename directory entries.

### Example: /tmp Directory

Linux uses `/tmp` to store temporary files.

Multiple users and applications can create temporary files inside it.

Check its permissions:

```bash
ls -ld /tmp
```

Example output:

```text
drwxrwxrwt 10 root root 4096 Dec 17 10:00 /tmp
```

Notice the `t` at the end.

This indicates that the Sticky Bit is enabled.

### How Sticky Bit Works

```mermaid
flowchart TD
    A["Shared Directory: /tmp"] --> B["Sticky Bit Enabled"]

    B --> C["User A creates fileA"]
    B --> D["User B creates fileB"]

    C --> E["User B cannot delete fileA"]
    D --> F["User A cannot delete fileB"]

    E --> G["Files are protected"]
    F --> G

    style B fill:#fff3cd,stroke:#d39e00,color:#333
    style G fill:#d1e7dd,stroke:#198754,color:#333
```

The following users can normally delete or rename an entry inside a sticky directory:

- The owner of the file.
- The owner of the directory.
- The root user or a process with the required privileges.

This helps protect files in shared directories.

## 5. Understanding Special Permission Values

Linux uses additional numeric values for special permissions.

| Special Permission | Numeric Value |
|---|---:|
| SUID | 4 |
| SGID | 2 |
| Sticky Bit | 1 |

These values are placed before the normal three-digit permission value.

For example:

| Permission | Meaning |
|---|---|
| `4755` | SUID + `755` |
| `2755` | SGID + `755` |
| `1777` | Sticky Bit + `777` |
| `2770` | SGID + `770` |

Let's understand the permission `4755`:

```text
4755

4 = SUID

7 = Owner permissions (rwx)
5 = Group permissions (r-x)
5 = Others permissions (r-x)
```

The first digit represents the special permission, while the remaining three digits represent normal permissions.

## 6. Setting Special Permissions Using chmod

We can enable or remove special permissions using the `chmod` command.

### Enable SUID

```bash
sudo chmod u+s program
```

This enables SUID on the executable file.

### Remove SUID

```bash
sudo chmod u-s program
```

This removes SUID.

### Enable SGID

```bash
sudo chmod g+s project/
```

This enables SGID on the directory.

### Remove SGID

```bash
sudo chmod g-s project/
```

This removes SGID.

### Enable Sticky Bit

```bash
sudo chmod +t shared/
```

This enables the Sticky Bit on the directory.

### Remove Sticky Bit

```bash
sudo chmod -t shared/
```

This removes the Sticky Bit.

We can also use numeric permissions:

```bash
sudo chmod 4755 program
```

Enables SUID with normal permissions `755`.

```bash
sudo chmod 2770 project/
```

Enables SGID with normal permissions `770`.

```bash
sudo chmod 1777 shared/
```

Enables Sticky Bit with normal permissions `777`.

**Security Warning:** Do not enable SUID or SGID on arbitrary programs just for practice. Incorrect special permissions can create security risks. Use trusted programs and understand the effect before changing these permissions.

## 7. Checking Special Permissions

We can use `ls -l` to check whether special permissions are enabled.

```bash
ls -l
```

Examples:

**SUID:**

```text
-rwsr-xr-x
```

**SGID:**

```text
-rwxr-sr-x
```

**Sticky Bit:**

```text
drwxrwxrwt
```

The letters `s`, `S`, `t`, and `T` help identify special permission states.

- Lowercase `s` – Special permission and execute permission are enabled.
- Uppercase `S` – Special permission is enabled, but execute permission is not.
- Lowercase `t` – Sticky Bit and directory execute permission are enabled.
- Uppercase `T` – Sticky Bit is enabled, but directory execute permission is not.

## 8. SUID vs SGID vs Sticky Bit

Let's compare all three special permissions.

| Feature | SUID | SGID | Sticky Bit |
|---|---|---|---|
| Main purpose | Effective user identity | Effective group identity / group inheritance | Restrict deletion and renaming |
| Common use | Executable files | Executable files and shared directories | Shared directories |
| Symbol | `s` | `s` | `t` |
| Numeric value | `4` | `2` | `1` |

## 9. Why Are Special Permissions Important in DevOps?

DevOps engineers manage Linux servers where applications, services, and multiple users share resources.

Special permissions help to:

- Allow specific programs to perform required privileged operations.
- Maintain group ownership in shared project directories.
- Protect users' files in shared temporary directories.
- Manage access more carefully on multi-user servers.
- Improve Linux server security.

For example, a shared project directory can use SGID so that files created by different developers inherit the same group ownership.

The Sticky Bit can protect users' temporary files from being deleted by other users.

**Security Note:** SUID and SGID executables can create security risks if configured incorrectly. Avoid enabling them unless there is a clear requirement. Always inspect existing special permissions during server security checks.

## Key Takeaways

- SUID runs an executable with the file owner's effective user ID.
- SGID runs an executable with the file group's effective group ID.
- SGID on directories helps maintain group ownership of newly created files and subdirectories.
- Sticky Bit restricts users from deleting or renaming other users' files in shared directories.
- `chmod` is used to enable or remove special permissions.
- `ls -l` helps identify special permission symbols.
- Special permissions must be configured carefully to maintain Linux server security.

Understanding special permissions helps administrators manage shared resources and protect Linux servers.
