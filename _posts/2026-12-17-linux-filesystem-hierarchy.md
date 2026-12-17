---
layout: post
title: "Linux Filesystem Hierarchy"
date: 2026-12-17 10:00:00 +0000
categories: [DevOps, Linux Administration]
tags: [linux, filesystem, storage]
mermaid: true
---

When working with Linux, files and directories are organized in a specific structure.

Unlike Windows, where drives are commonly displayed as `C:`, `D:`, and `E:`, Linux organizes its files and directories under a single starting point called the **root directory**.

This structure is called the **Linux Filesystem Hierarchy**.

Let's understand how it works and what each important directory is used for.

## 1. What Is a Linux Filesystem?

A **filesystem** is the method an operating system uses to organize, store, and access files on a storage device.

For example, when you save a document, install an application, or store a log file, Linux uses its filesystem to manage that data.

Linux organizes files and directories in a tree-like structure.

## 2. Root Directory (`/`)

The root directory is the starting point of the entire Linux filesystem.

It is represented by a forward slash (`/`).

All files and directories in Linux exist under this directory.

For example:

```text
/
├── home
├── etc
├── var
├── usr
├── root
└── tmp
```

Each directory has a specific purpose.

## 3. Important Linux Directories

Let's understand the directories commonly used when managing Linux systems.

### `/home` – User Directories

The `/home` directory contains personal directories for normal users.

For example:

```text
/home/vignesh
```

This is the home directory of a user named `vignesh`.

Users commonly store their documents, downloads, and personal files here.

### `/root` – Root User's Home Directory

The `/root` directory is the home directory of the root user.

The **root user** is the administrator account in Linux, which has powerful permissions to manage the system.

Remember:

- `/` is the root directory of the entire filesystem.
- `/root` is the home directory of the root user.

They are not the same.

### `/etc` – Configuration Files

The `/etc` directory stores system-wide configuration files.

A **configuration file** contains settings that control how an application or system service works.

Examples:

```text
/etc/hostname
/etc/hosts
/etc/ssh/
/etc/fstab
```

These files and directories are used to configure different parts of the Linux system.

### `/var` – Variable Data

The `/var` directory stores data that changes frequently while the system is running.

For example:

- System logs.
- Application logs.
- Cache data.
- Mail and other service data.

One important directory is:

```text
/var/log
```

It contains system and application log files.

Logs help administrators understand system activities and troubleshoot problems.

### `/usr` – User Applications and Programs

The `/usr` directory contains many installed programs, libraries, and shared resources.

For example:

```text
/usr/bin
/usr/sbin
/usr/lib
/usr/share
```

Some important locations:

- `/usr/bin` – Many commonly used executable programs.
- `/usr/sbin` – System administration programs.
- `/usr/lib` – Libraries used by programs.
- `/usr/share` – Shared application data, such as documentation.

An **executable** is a program that the system can run.

### `/bin` – Essential Commands

The `/bin` directory contains essential commands used by the system and users.

Examples include:

```text
ls
cp
mv
cat
```

On modern Ubuntu systems, `/bin` is commonly linked to `/usr/bin`.

This means both paths may refer to the same underlying location.

### `/sbin` – System Administration Commands

The `/sbin` directory contains important system administration programs.

These programs are used for system management and maintenance.

On modern Ubuntu systems, `/sbin` is commonly linked to `/usr/sbin`.

### `/tmp` – Temporary Files

The `/tmp` directory stores temporary files created by applications and users.

For example, an application may create temporary files while processing data.

Temporary files may be deleted automatically during system cleanup or reboot, depending on the system configuration.

Do not store important permanent data here.

### `/boot` – Boot Files

The `/boot` directory contains files required to start the Linux operating system.

Examples include:

- Linux kernel files.
- Bootloader-related files.
- Initial startup files.

The **Linux kernel** is the core part of the operating system that manages hardware and system resources.

### `/dev` – Device Files

The `/dev` directory contains special files that allow programs to interact with hardware and system devices.

Examples:

```text
/dev/sda
/dev/null
/dev/zero
```

For example, `/dev/sda` may represent a storage device.

These are not ordinary files like documents or images.

### `/proc` – Process and System Information

The `/proc` directory provides information about running processes and the Linux kernel.

A **process** is a program that is currently running.

It is a virtual filesystem, meaning its contents are generated by the running system rather than stored as ordinary files on a disk.

For example:

```text
/proc/cpuinfo
/proc/meminfo
```

These files provide information about the CPU and memory.

### `/sys` – Hardware and Kernel Information

The `/sys` directory provides information about hardware devices, drivers, and kernel features.

Like `/proc`, it is a virtual filesystem.

It helps Linux manage and expose information about connected devices.

### `/mnt` – Temporary Mount Point

The `/mnt` directory is commonly used as a temporary location to attach another filesystem.

For example, an administrator may mount an additional storage device at:

```text
/mnt/data
```

### `/media` – Removable Devices

The `/media` directory is commonly used for removable storage devices.

For example:

- USB drives.
- External storage devices.
- Memory cards.

Desktop Linux systems often mount removable devices under this directory automatically.


## 4. Linux Filesystem Hierarchy Structure

The root directory (`/`) is the starting point of the Linux filesystem. All other directories are organized under it.

```mermaid
mindmap
  root((/ Root))
    User Directories
      /home
      /root
    Configuration
      /etc
    Programs and Data
      /usr
      /var
      /bin
      /sbin
    System Information
      /boot
      /dev
      /proc
      /sys
    Storage
      /mnt
      /media
    Temporary Files
      /tmp
```

Each directory serves a specific purpose in the Linux operating system.


## 5. Important Directories at a Glance

| Directory | Purpose |
|---|---|
| `/` | Starting point of the filesystem. |
| `/home` | Normal users' personal directories. |
| `/root` | Root user's home directory. |
| `/etc` | System configuration files. |
| `/var` | Logs and frequently changing data. |
| `/usr` | Installed programs and shared resources. |
| `/bin` | Essential commands. |
| `/sbin` | System administration commands. |
| `/tmp` | Temporary files. |
| `/boot` | Boot-related files. |
| `/dev` | Device files. |
| `/proc` | Process and kernel information. |
| `/sys` | Hardware and kernel information. |
| `/mnt` | Common temporary mount location. |
| `/media` | Removable device mount locations. |

## 6. How to Explore Linux Directories

You can use the following commands to view important directories on your Ubuntu server.

**View the root directory:**

```bash
ls /
```

Displays the directories available under `/`.

**View configuration files:**

```bash
ls /etc
```

Displays files and directories inside `/etc`.

**View system logs:**

```bash
ls /var/log
```

Displays available log files.

**View boot files:**

```bash
ls /boot
```

Displays boot-related files.

**Check filesystem information:**

```bash
df -h
```

Displays mounted filesystems and their storage usage.

## 7. Why Is Linux Filesystem Hierarchy Important for DevOps?

Understanding the filesystem hierarchy helps when working with Linux servers and applications.

For example:

- `/etc` helps you locate configuration files.
- `/var/log` helps you troubleshoot application and system errors.
- `/home` is used for normal user files.
- `/usr` contains many installed programs.
- `/boot` contains files required for system startup.
- `/mnt` is useful when working with additional storage.

When deploying applications and managing servers, knowing where files belong makes administration easier.

## 8. Key Takeaways

- Linux organizes files in a tree-like structure.
- The root directory (`/`) is the starting point of the filesystem.
- `/home` stores normal users' personal files.
- `/etc` stores system configuration files.
- `/var/log` contains system and application logs.
- `/usr` contains many installed programs and shared resources.
- `/boot` contains boot-related files.
- `/dev`, `/proc`, and `/sys` provide access to device and system information.

Understanding the Linux filesystem hierarchy is an important foundation for Linux administration and DevOps.
