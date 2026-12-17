---
layout: post
title: "Disk Partitions and Filesystems"
date: 2026-12-17 10:15:00 +0000
categories: [DevOps, Linux Administration]
tags: [linux, storage, partitions]
mermaid: true
---

Every computer needs storage to save files, applications, and operating system data.

In Linux, storage is managed using disks, partitions, and filesystems.

Before working with Linux servers, it is important to understand how these three work together.

## 1. What Is a Disk?

A **disk** is a storage device used to store data permanently.

Examples include:

- HDD (Hard Disk Drive)
- SSD (Solid State Drive)

A disk stores the operating system, applications, configuration files, and user data.

For example, your Linux server may have one disk with 512 GB of storage.

Linux identifies disks using device names such as:

```text
/dev/sda
/dev/sdb
/dev/nvme0n1
```

These names represent storage devices connected to the system.

## 2. What Is Disk Partitioning?

**Disk partitioning** means dividing one physical disk into smaller logical sections called partitions.

Each partition can be used for a different purpose.

For example, a 512 GB disk can be divided into:

- Partition 1 – Operating System
- Partition 2 – User Data
- Partition 3 – Backup Storage

This helps organize storage and manage different types of data separately.

### Disk and Partition Structure

The following diagram shows how one disk can be divided into multiple partitions.

```mermaid
flowchart TB
    A["Physical Disk - 512 GB"]

    A --> B["Partition 1 - 100 GB"]
    A --> C["Partition 2 - 300 GB"]
    A --> D["Partition 3 - 112 GB"]

    B --> E["Operating System"]
    C --> F["Application and User Data"]
    D --> G["Backup Data"]
```

These are example sizes and purposes. Actual partition layouts depend on the system requirements.

## 3. Understanding Linux Disk Names

Linux represents storage devices as files inside the `/dev` directory.

Some common disk names are:

| Device Name | Meaning |
|---|---|
| `/dev/sda` | First detected SATA or SCSI-style disk |
| `/dev/sdb` | Another SATA or SCSI-style disk |
| `/dev/sda1` | First partition of `/dev/sda` |
| `/dev/sda2` | Second partition of `/dev/sda` |
| `/dev/nvme0n1` | NVMe storage device |
| `/dev/nvme0n1p1` | First partition of that NVMe device |

**Important:** Disk names depend on the storage hardware and how devices are detected. They do not always indicate a fixed physical order.

## 4. What Is a Filesystem?

A **filesystem** is a method used by an operating system to organize, store, and access files on a storage device or partition.

Without a filesystem, Linux cannot manage normal files and directories on that storage in the usual way.

A filesystem manages information such as:

- File names
- Directory structure
- File permissions
- File locations
- Available storage space

After creating a partition, we usually create a filesystem on it before using it to store files.

### Common Linux Filesystems

Linux supports different filesystem types.

| Filesystem | Description |
|---|---|
| ext4 | Common Linux filesystem with good stability |
| XFS | Designed for high-performance storage and large files |
| Btrfs | Supports features such as snapshots and data checksums |
| FAT32 | Commonly used on USB drives and removable storage |

**Note:** Ubuntu commonly uses ext4 as its default filesystem for many installations.

## 5. Partition vs Filesystem

These two concepts are related but serve different purposes.

| Feature | Partition | Filesystem |
|---|---|---|
| Meaning | A section of a disk | A method of organizing data |
| Purpose | Divides storage | Manages files and directories |
| Example | `/dev/sda1` | ext4 |
| Created using | Partitioning tools | Filesystem creation tools |

Think of a partition as an empty storage section and a filesystem as the structure that makes it ready to organize files.

## 6. Useful Linux Disk Management Commands

Linux provides commands to inspect storage devices, partitions, and filesystem information.

**1. List Block Devices**

```bash
lsblk
```

Displays available disks, partitions, and their relationships.

Example output:

```text
NAME   SIZE TYPE MOUNTPOINTS
sda    512G disk
├─sda1 100G part /
├─sda2 300G part /home
└─sda3 112G part
```

The output above is only an example. Your actual system may show a different layout.

**2. Display Disk Space**

```bash
df -h
```

Shows available and used space on mounted filesystems.

The `-h` option displays sizes in a human-readable format, such as GB and MB.

**3. Display Filesystem Information**

```bash
lsblk -f
```

Shows filesystem types, UUIDs, and mount points.

A UUID (Universally Unique Identifier) is a unique identifier used to identify a filesystem.

**4. Display Disk Partition Information**

```bash
sudo fdisk -l
```

Lists detected disks and their partition information.

The `-l` option means list.

**5. Display Mounted Filesystems**

```bash
findmnt
```

Shows which filesystems are mounted and where they are accessible.

## 7. Creating a Filesystem

Linux provides the `mkfs` command to create a filesystem on a partition.

For example:

```bash
sudo mkfs.ext4 /dev/sdb1
```

This creates an ext4 filesystem on `/dev/sdb1`.

**Warning:** This is a destructive operation. It can erase existing filesystem data on the selected partition. Never run it on your operating system disk or a partition containing important data.

For beginners, use the inspection commands first. You do not need to create or format a partition just to learn these concepts.

## 8. Why Disk Management Matters in DevOps

Disk and filesystem knowledge is important when managing Linux servers.

DevOps engineers use these concepts to:

- Check available server storage.
- Identify disks and partitions.
- Monitor disk usage.
- Manage application storage.
- Understand storage issues during deployment.
- Prepare additional storage for applications and databases.

For example, when a server runs out of disk space, an engineer can check usage with:

```bash
df -h
```

To identify which directories are using more space:

```bash
sudo du -sh /var/log
```

The `du` command estimates disk usage. The `-s` option shows a summary, and `-h` makes the size easier to read.

## 9. Key Takeaways

- A disk is a physical storage device such as an HDD or SSD.
- A partition is a logical section of a disk.
- A filesystem organizes files and directories inside storage.
- ext4 and XFS are common Linux filesystems.
- `lsblk` displays disks and partitions.
- `df -h` displays filesystem storage usage.
- `lsblk -f` displays filesystem information.
- `mkfs` creates a filesystem and must be used carefully.
