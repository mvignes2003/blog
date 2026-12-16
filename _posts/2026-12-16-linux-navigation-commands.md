---
layout: post
title: "Navigation & Directory Commands"
date: 2026-12-16 11:00:00 +0000
categories: [DevOps, Linux Administration]
tags: [linux, commands, navigation]
mermaid: true
---

When working with Linux, you need to move between different folders to access files and manage your system.

Linux provides simple commands to navigate between folders using the terminal.

Let's learn the essential navigation commands with practical examples.

## 1. What Is a Directory?

A **directory** is another name for a folder.

Directories help organize files in a Linux system.

For example:

```text
/home
    └── vignesh
        ├── Documents
        ├── Downloads
        └── Projects
```

Here, `home`, `vignesh`, `Documents`, `Downloads`, and `Projects` are directories.

## 2. pwd – Print Working Directory

The `pwd` command shows your current location in the Linux filesystem.

**Command:**

```bash
pwd
```

**Example output:**

```text
/home/vignesh
```

This means you are currently inside the `vignesh` directory.

## 3. ls – List Directory Contents

The `ls` command displays the files and directories available in your current location.

**Command:**

```bash
ls
```

**Example output:**

```text
Documents  Downloads  Projects
```

### Useful ls Options

Options change how a command works.

| Command | Purpose |
|---|---|
| `ls` | Lists files and directories. |
| `ls -l` | Shows detailed information. |
| `ls -a` | Shows hidden files too. |
| `ls -lh` | Shows file sizes in a readable format. |
| `ls -la` | Shows detailed information, including hidden files. |

**Example:**

```bash
ls -la
```

Linux hidden files usually start with a dot (`.`).

For example, `.bashrc` is a hidden configuration file.

## 4. cd – Change Directory

The `cd` command is used to move from one directory to another.

**Example:**

```bash
cd Documents
```

This moves you into the `Documents` directory.

Check your current location:

```bash
pwd
```

**Output:**

```text
/home/vignesh/Documents
```

### Other Useful cd Commands

| Command | Purpose |
|---|---|
| `cd ..` | Moves one directory backward to the parent directory. |
| `cd /` | Moves to the root directory. |
| `cd ~` | Moves to your home directory. |
| `cd -` | Returns to your previous directory. |
| `cd` | Moves to your home directory. |

**Example:**

```bash
cd ..
```

If you are in `/home/vignesh/Documents`, this moves you to `/home/vignesh`.

## 5. Understanding Linux Directory Paths

A **path** is the location of a file or directory in the filesystem.

Linux uses two types of paths.

### Absolute Path

An absolute path gives the complete location starting from the root directory (`/`).

Example:

```bash
cd /home/vignesh/Documents
```

You can use this command from any directory because it specifies the complete location.

### Relative Path

A relative path gives the location based on your current directory.

Example:

```bash
cd Documents
```

This works when `Documents` is inside your current directory.

### Absolute Path vs Relative Path

| Absolute Path | Relative Path |
|---|---|
| Starts from `/`. | Starts from the current location. |
| Gives the complete location. | Gives the location based on where you are. |
| Works from any directory. | Depends on your current directory. |

## 6. Useful Directory Navigation Symbols

Linux uses a few special symbols to make navigation easier.

| Symbol | Meaning |
|---|---|
| `/` | Root directory. |
| `~` | Current user's home directory. |
| `.` | Current directory. |
| `..` | Parent directory. |

For example:

```bash
cd ../Downloads
```

This moves one directory up and then enters the `Downloads` directory.

## 7. Key Takeaways

- `pwd` displays your current directory.
- `ls` lists files and directories.
- `cd` changes your current directory.
- Absolute paths start from `/`.
- Relative paths depend on your current location.
- `.` represents the current directory, and `..` represents its parent.

These are some of the most frequently used commands when working with Linux servers.
