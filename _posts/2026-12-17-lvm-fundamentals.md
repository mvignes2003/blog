---
layout: post
title: "LVM Fundamentals"
date: 2026-12-17 10:25:00 +0000
categories: [DevOps, Linux Administration]
tags: [linux, storage, lvm]
mermaid: true
---

In Linux, we can divide a disk into partitions and create filesystems on them.

But what happens when a server needs more storage later?

Managing storage using traditional partitions can become difficult when storage requirements change.

Linux provides a solution called **LVM (Logical Volume Manager)**.

LVM helps us manage storage more flexibly by combining physical storage and creating logical volumes from it.

Let's understand how it works.

## 1. What Is LVM?

**LVM (Logical Volume Manager)** is a Linux storage management system that allows us to create and manage flexible storage volumes.

With traditional partitions, changing storage sizes can be difficult.

LVM makes storage management easier by allowing us to:

- Combine storage from multiple disks.
- Create logical volumes.
- Increase storage space when needed.
- Manage storage more flexibly.

For example, imagine your application server has a storage volume of 20 GB.

Later, your application needs another 10 GB.

With LVM, you can extend the logical volume if enough free space is available in the volume group or after adding more storage.

## 2. Why Do We Need LVM?

Let's compare traditional partitioning with LVM.

| Traditional Partitioning | LVM |
|---|---|
| Storage is managed through fixed partitions | Storage is managed through logical volumes |
| Changing partition sizes can be difficult | Volumes can be extended more flexibly |
| Combining storage from multiple disks is less flexible | Multiple physical volumes can be combined |
| Storage changes may require more planning | Storage can be adjusted when free space is available |

LVM is useful when server storage requirements change over time.

## 3. Understanding the Three Main LVM Components

LVM uses three important components:

1. Physical Volume (PV)
2. Volume Group (VG)
3. Logical Volume (LV)

Let's understand each one.

### Physical Volume (PV)

A **Physical Volume (PV)** is a disk or disk partition prepared for use by LVM.

For example:

```text
/dev/sdb1
/dev/sdc1
```

These storage devices can be initialized as physical volumes.

Think of a Physical Volume as the storage provided to LVM.

### Volume Group (VG)

A **Volume Group (VG)** is a storage pool created by combining one or more physical volumes.

For example:

Imagine you have two physical volumes:

- PV 1 – 20 GB
- PV 2 – 30 GB

LVM can combine them into one Volume Group with approximately 50 GB of storage.

Think of a Volume Group as a storage pool from which logical volumes can be created.

### Logical Volume (LV)

A **Logical Volume (LV)** is a virtual storage volume created from the available space in a Volume Group.

For example:

From a 50 GB Volume Group, you can create:

- LV 1 – 20 GB for application data.
- LV 2 – 15 GB for database storage.
- Remaining space – 15 GB available for future use.

A filesystem can then be created on a logical volume so Linux can store files and directories on it.

## 4. How LVM Works

The following diagram shows how Physical Volumes, Volume Groups, and Logical Volumes work together.

```mermaid
flowchart TB
    A["Physical Volumes (PV)"]
    B["Volume Group (VG)"]
    C["Logical Volumes (LV)"]

    A --> B
    B --> C

    A1["PV 1 - 20 GB"]
    A2["PV 2 - 30 GB"]

    A1 --> A
    A2 --> A

    C --> D["LV 1 - 20 GB"]
    C --> E["LV 2 - 15 GB"]
    C --> F["15 GB Free Space"]
```

The process works like this:

1. Prepare disks or partitions as Physical Volumes.
2. Combine Physical Volumes into a Volume Group.
3. Create Logical Volumes from the available storage.
4. Create a filesystem on each Logical Volume.
5. Mount the filesystem to access its files.

**Remember this simple relationship:**

- PV → Provides storage.
- VG → Combines storage into a pool.
- LV → Uses storage from that pool.

## 5. Understanding LVM Commands

Linux provides several commands to manage LVM.

### Check Physical Volumes

```bash
sudo pvs
```

Displays available Physical Volumes and their storage information.

### Check Volume Groups

```bash
sudo vgs
```

Displays Volume Groups, their total size, and available free space.

### Check Logical Volumes

```bash
sudo lvs
```

Displays Logical Volumes and their sizes.

You can also use:

```bash
lsblk
```

This displays disks, partitions, and logical volume relationships.

## 6. Creating LVM Storage

Let's understand the basic process of creating LVM storage.

For learning purposes, imagine you have an unused disk partition:

```text
/dev/sdb1
```

**Step 1: Create a Physical Volume**

```bash
sudo pvcreate /dev/sdb1
```

This initializes the selected partition for LVM.

**Step 2: Create a Volume Group**

```bash
sudo vgcreate vg_data /dev/sdb1
```

This creates a Volume Group named `vg_data`.

**Step 3: Create a Logical Volume**

```bash
sudo lvcreate -L 10G -n lv_data vg_data
```

This creates a 10 GB Logical Volume named `lv_data` inside `vg_data`.

**Step 4: Create a Filesystem**

```bash
sudo mkfs.ext4 /dev/vg_data/lv_data
```

This creates an ext4 filesystem on the Logical Volume.

**Step 5: Create a Mount Point**

```bash
sudo mkdir -p /mnt/lvm_data
```

**Step 6: Mount the Logical Volume**

```bash
sudo mount /dev/vg_data/lv_data /mnt/lvm_data
```

Now the Logical Volume is accessible through `/mnt/lvm_data`.

**Step 7: Verify the Setup**

```bash
sudo pvs
sudo vgs
sudo lvs
lsblk
df -h
```

These commands help verify the LVM configuration and available storage.

**Important:** The commands above are examples, not commands to run blindly on your existing Ubuntu Server. `/dev/sdb1` must be an unused partition that you have identified correctly. `pvcreate` and `mkfs.ext4` can overwrite existing storage metadata or filesystem data. Always back up important data before creating LVM storage.

## 7. Extending a Logical Volume

One useful feature of LVM is that we can increase a Logical Volume's size when additional free space is available.

For example, imagine your Logical Volume currently has 10 GB.

You want to increase it by another 5 GB.

Use:

```bash
sudo lvextend -r -L +5G /dev/vg_data/lv_data
```

Let's understand the options:

- `lvextend` – Increases the Logical Volume size.
- `-L +5G` – Adds another 5 GB.
- `-r` – Also resizes the filesystem when supported.
- `/dev/vg_data/lv_data` – Target Logical Volume.

The `-r` option helps extend both the Logical Volume and its filesystem.

This requires enough free space in the Volume Group.

## 8. Reducing a Logical Volume

LVM also supports reducing the size of a Logical Volume.

However, reducing storage is more dangerous than extending it.

If the filesystem is not reduced correctly before reducing the Logical Volume, data can be lost.

For example, an ext4 filesystem must be unmounted and checked before shrinking.

A simplified sequence for an ext4 filesystem is:

```bash
sudo umount /mnt/lvm_data
sudo e2fsck -f /dev/vg_data/lv_data
sudo resize2fs /dev/vg_data/lv_data 10G
sudo lvreduce -L 10G /dev/vg_data/lv_data
```

These commands are an illustration of the process, not a beginner practice task.

**Important:**

- Always take a backup first.
- Check actual filesystem usage before reducing.
- The filesystem must be shrunk before the Logical Volume.
- XFS filesystems cannot be shrunk using the normal XFS tools.

For beginners, focus on understanding volume extension first. Do not practise reducing volumes on a system containing important data.

## 9. Useful LVM Commands

| Command | Purpose |
|---|---|
| `pvs` | Display Physical Volumes |
| `vgs` | Display Volume Groups |
| `lvs` | Display Logical Volumes |
| `pvcreate` | Initialize a Physical Volume |
| `vgcreate` | Create a Volume Group |
| `lvcreate` | Create a Logical Volume |
| `lvextend` | Increase Logical Volume size |
| `lvreduce` | Reduce Logical Volume size |
| `lsblk` | Display storage devices and relationships |

## 10. Why LVM Matters in DevOps

LVM is useful when managing Linux servers that need flexible storage management.

DevOps and system administrators use LVM to:

- Manage application storage.
- Increase storage when applications grow.
- Organize database storage.
- Combine storage from multiple disks.
- Manage server storage more flexibly.
- Prepare storage for different server requirements.

For example, when an application requires more disk space, an administrator can extend its Logical Volume if the Volume Group has enough free storage.

This helps manage storage without relying only on fixed traditional partitions.

## 11. Key Takeaways

- LVM stands for Logical Volume Manager.
- PV (Physical Volume) provides storage to LVM.
- VG (Volume Group) combines Physical Volumes into a storage pool.
- LV (Logical Volume) provides usable storage from a Volume Group.
- LVM allows flexible storage management.
- `pvs`, `vgs`, and `lvs` display LVM information.
- Logical Volumes can be extended when enough free space is available.
- Reducing Logical Volumes requires extra care to prevent data loss.
