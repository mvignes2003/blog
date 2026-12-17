---
layout: post
title: "chmod, chown & chgrp"
date: 2026-12-17 11:10:00 +0000
categories: [DevOps, Linux Administration]
tags: [linux, permissions, chmod, chown]
mermaid: true
---

In Linux, every file and directory has permissions that control who can access it.

For example:

- Who can read a file?
- Who can modify a file?
- Who can execute a file?
- Who owns a directory?

Linux provides three important commands to manage file permissions and ownership:

- `chmod` – Changes file or directory permissions.
- `chown` – Changes file or directory ownership.
- `chgrp` – Changes group ownership.

Let's understand how they work.

## 1. Understanding Linux File Permissions

Linux uses three basic permissions:

| Permission | Symbol | Meaning |
|---|---|---|
| Read | `r` | View file contents or list directory contents |
| Write | `w` | Modify a file or create/delete entries in a directory |
| Execute | `x` | Run a file or access a directory |

For example:

```bash
ls -l
```

Output:

```text
-rwxr-xr--
```

This output represents the permissions assigned to a file.

Let's understand each part.

## 2. Understanding Permission Groups

Linux permissions are divided into three groups:

1. User (Owner)
2. Group
3. Others

Consider this permission:

```text
-rwxr-xr--
```

<escape> </escape>

```text
-   rwx   r-x   r--
|    |     |     |
|    |     |     └── Others
|    |     └──────── Group
|    └────────────── Owner
└─────────────────── File type
```

Explanation:

- `-` – Regular file.
- `rwx` – Owner can read, write, and execute.
- `r-x` – Group can read and execute.
- `r--` – Others can only read.

The first character represents the file type. For example:

- `-` – Regular file.
- `d` – Directory.
- `l` – Symbolic link.

## 3. Checking File Permissions

We use the `ls -l` command to view file permissions and ownership.

```bash
ls -l
```

Example output:

```text
-rw-r--r-- 1 vignesh developers 1200 Dec 18 10:00 app.txt
```

Let's understand the important fields:

| Field | Meaning |
|---|---|
| `-rw-r--r--` | File type and permissions |
| `vignesh` | Owner |
| `developers` | Group |
| `1200` | File size in bytes |
| `app.txt` | File name |

This command helps administrators check who owns a file and what permissions are assigned to it.

## 4. Using chmod – Changing File Permissions

The `chmod` command is used to change permissions for files and directories.

For example, create a file:

```bash
touch app.sh
```

Check its current permissions:

```bash
ls -l app.sh
```

To give the owner execute permission:

```bash
chmod u+x app.sh
```

Here:

- `u` – User (owner)
- `+` – Add permission
- `x` – Execute permission

Now check the permissions:

```bash
ls -l app.sh
```

You should see execute permission added for the owner.

### Symbolic Method

The symbolic method uses letters and operators to change permissions.

| Symbol | Meaning |
|---|---|
| `u` | Owner |
| `g` | Group |
| `o` | Others |
| `a` | All users |
| `+` | Add permission |
| `-` | Remove permission |
| `=` | Set exact permission |

Examples:

**Add read permission for the owner:**

```bash
chmod u+r app.txt
```

**Remove write permission from the group:**

```bash
chmod g-w app.txt
```

**Add execute permission for everyone:**

```bash
chmod a+x app.sh
```

**Set read and write permissions for the owner only:**

```bash
chmod u=rw,go= app.txt
```

This gives the owner read and write permissions and removes permissions from the group and others.

### Numeric Method

Linux also allows us to change permissions using numbers.

Each permission has a numeric value:

| Permission | Value |
|---|---:|
| Read (`r`) | 4 |
| Write (`w`) | 2 |
| Execute (`x`) | 1 |

We add these values to create a permission number.

For example:

| Permission | Calculation | Value |
|---|---|---:|
| `rwx` | 4 + 2 + 1 | 7 |
| `rw-` | 4 + 2 | 6 |
| `r-x` | 4 + 1 | 5 |
| `r--` | 4 | 4 |
| `---` | 0 | 0 |

Each permission number represents:

1. Owner
2. Group
3. Others

For example:

```bash
chmod 755 app.sh
```

This means:

```text
Owner  = 7 = rwx
Group  = 5 = r-x
Others = 5 = r-x
```

Another example:

```bash
chmod 644 app.txt
```

This means:

```text
Owner  = 6 = rw-
Group  = 4 = r--
Others = 4 = r--
```

Common permission values:

| Permission | Owner | Group | Others |
|---|---|---|---|
| `755` | `rwx` | `r-x` | `r-x` |
| `644` | `rw-` | `r--` | `r--` |
| `700` | `rwx` | `---` | `---` |
| `600` | `rw-` | `---` | `---` |

**Important:** These are common examples, not permissions that should be applied to every file or directory. Choose permissions based on what access is actually required.

## 5. Changing Directory Permissions

The `chmod` command also works with directories.

Create a directory:

```bash
mkdir project
```

Give the owner full access and allow the group and others to read and access the directory:

```bash
chmod 755 project
```

To apply permissions recursively to a directory and its contents:

```bash
chmod -R 755 project
```

The `-R` option means recursive.

**Warning:** Recursive permission changes can affect every file and subdirectory. Applying the same permissions to all files and directories may cause security or application problems. Use it carefully.

## 6. Using chown – Changing File Ownership

Every Linux file has an owner.

The `chown` command changes the owner of a file or directory.

For example:

```bash
sudo chown developer1 app.txt
```

This changes the owner of `app.txt` to `developer1`.

To change both the owner and group:

```bash
sudo chown developer1:developers app.txt
```

Here:

- `developer1` – New owner.
- `developers` – New group.

To change ownership of a directory and its contents:

```bash
sudo chown -R developer1:developers project/
```

The `-R` option applies the ownership change recursively.

## 7. Using chgrp – Changing Group Ownership

The `chgrp` command changes the group ownership of a file or directory.

For example:

```bash
sudo chgrp developers app.txt
```

This changes the group ownership of `app.txt` to `developers`.

To change the group of a directory and its contents:

```bash
sudo chgrp -R developers project/
```

Use this command when you need to change group ownership without changing the file owner.

## 8. Understanding chmod, chown & chgrp

These three commands have different responsibilities.

| Command | Purpose | Example |
|---|---|---|
| `chmod` | Change permissions | `chmod 755 app.sh` |
| `chown` | Change owner | `chown developer1 app.txt` |
| `chgrp` | Change group | `chgrp developers app.txt` |

Remember:

- `chmod` controls what users can do.
- `chown` controls who owns the file.
- `chgrp` controls which group owns the file.

## 9. Common Linux Permission Examples

Here are some common examples used when managing Linux files and directories.

**Example 1: Make a script executable**

```bash
chmod +x deploy.sh
```

This adds execute permission to the file for all three permission classes, subject to any other access restrictions.

**Example 2: Protect a configuration file**

```bash
chmod 600 config.txt
```

Only the owner gets read and write permissions.

**Example 3: Allow a group to access a project directory**

```bash
sudo chown -R developer1:developers project/
chmod 770 project/
```

The owner and group get full permissions, while others get no permissions.

**Example 4: Check ownership and permissions**

```bash
ls -l
```

This displays the owner, group, and permissions of files.

## 10. Why Are File Permissions Important in DevOps?

DevOps engineers work with application files, configuration files, deployment scripts, and Linux servers.

Correct permissions help to:

- Protect sensitive configuration files.
- Control access to application directories.
- Allow deployment scripts to execute.
- Share project files with development teams.
- Prevent unauthorized file modifications.

For example, a deployment script may need execute permission before it can run.

A configuration file containing sensitive information should not be readable by everyone.

Using the correct permissions helps maintain server security.

## Key Takeaways

- Linux uses read, write, and execute permissions.
- Permissions are assigned to the owner, group, and others.
- `ls -l` displays file permissions and ownership.
- `chmod` changes file and directory permissions.
- `chown` changes ownership.
- `chgrp` changes group ownership.
- Numeric permissions use values `4`, `2`, and `1`.
- Correct permissions help protect Linux servers and applications.
