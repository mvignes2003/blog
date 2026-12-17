---
layout: post
title: "Mounting, fstab & Unmounting"
date: 2026-12-17 10:20:00 +0000
categories: [DevOps, Linux Administration]
tags: [linux, storage, fstab, mount]
mermaid: true
---

In Linux, a disk partition can contain a filesystem, but we need to make it accessible through the Linux directory structure.

This process is called **mounting**.

Linux uses mount points to access files stored on different partitions and storage devices.

Let's understand how mounting, `/etc/fstab`, and unmounting work.

## 1. What Is Mounting in Linux?

**Mounting** is the process of making a filesystem accessible at a specific directory in Linux.

For example, imagine you have an additional disk partition called:

```text
/dev/sdb1
```

You can make its files accessible through a directory such as:

```text
/mnt/data
```

After mounting, you can access the files through `/mnt/data`.


## 2. Understanding Mount Points

A **mount point** is a directory where a filesystem becomes accessible.

Linux does not normally use separate drive letters like Windows (`C:`, `D:`).

Instead, different filesystems are connected to directories within one filesystem hierarchy.

### How Mounting Works

```mermaid
flowchart TB
    A["Storage Device"] --> B["Partition"]
    B --> C["Filesystem"]
    C --> D["Mount Point"]
    D --> E["Access Files"]
```

For example:

- `/dev/sdb1` – Storage partition
- `ext4` – Filesystem type
- `/mnt/data` – Mount point
- `/mnt/data/backup.zip` – Example file accessible through that mount point


## 3. How to Mount a Filesystem

Let's understand the basic commands using an example.

**Step 1: Check Available Disks**

```bash
lsblk -f
```

This displays disks, partitions, filesystem types, and mount points.

**Step 2: Create a Mount Point**

```bash
sudo mkdir -p /mnt/data
```

This creates a directory called `data` inside `/mnt`.

The `-p` option also creates missing parent directories if necessary.

**Step 3: Mount the Partition**

```bash
sudo mount /dev/sdb1 /mnt/data
```

This makes the filesystem on `/dev/sdb1` accessible through `/mnt/data`.

**Step 4: Verify the Mount**

```bash
findmnt /mnt/data
```

This checks whether the filesystem is mounted at the specified location.

You can also check:

```bash
df -h
```

This displays mounted filesystems and their storage usage.

**Important:** `/dev/sdb1` is only an example. Before mounting anything, identify the correct partition using `lsblk -f`. Do not assume your system has a partition with this name.

## 4. What Is `/etc/fstab`?

When you manually mount a filesystem, it may not automatically mount again after a system restart.

Linux provides a configuration file called:

```text
/etc/fstab
```

The name `fstab` means **Filesystem Table**.

It stores information about filesystems that should be mounted automatically during system startup.

For example, a server may have a separate storage partition for application data.

Instead of mounting it manually after every restart, we can configure it in `/etc/fstab`.

### Understanding an fstab Entry

A typical entry looks like this:

```text
UUID=1234-abcd  /mnt/data  ext4  defaults  0  2
```

Let's understand each field.

| Field | Meaning |
|---|---|
| `UUID=1234-abcd` | Unique identifier of the filesystem |
| `/mnt/data` | Mount point |
| `ext4` | Filesystem type |
| `defaults` | Default mount options |
| `0` | Whether the filesystem is included in the old dump backup mechanism |
| `2` | Filesystem check order during boot |

The UUID shown above is only an example.

## 5. What Is UUID?

UUID stands for **Universally Unique Identifier**.

It is a unique identifier assigned to a filesystem.

Linux can use UUID instead of a device name such as `/dev/sdb1` to identify a filesystem.

Why is this useful?

Device names may change depending on how storage devices are detected. Using UUIDs helps Linux identify the correct filesystem more reliably.

To view filesystem UUIDs:

```bash
sudo blkid
```

You can also use:

```bash
lsblk -f
```

Example output:

```text
NAME   FSTYPE UUID
sda1   ext4   abcd-1234
sdb1   ext4   efgh-5678
```

The UUID values above are examples.

## 6. Configuring Automatic Mounting

Let's understand how `/etc/fstab` is used for automatic mounting.

**Step 1: Find the UUID**

```bash
sudo blkid /dev/sdb1
```

This displays the UUID and filesystem information for the selected partition.

**Step 2: Create the Mount Point**

```bash
sudo mkdir -p /mnt/data
```

**Step 3: Open the fstab File**

```bash
sudo nano /etc/fstab
```

Add an entry using the actual UUID and filesystem type:

```text
UUID=your-actual-uuid /mnt/data ext4 defaults 0 2
```

Replace `your-actual-uuid` with the real UUID.

**Step 4: Test the Configuration**

Before restarting the server, run:

```bash
sudo findmnt --verify
```

This checks the fstab configuration for errors.

Then test mounting:

```bash
sudo mount -a
```

This attempts to mount filesystems configured in `/etc/fstab` that are not already mounted.

Verify the result:

```bash
findmnt /mnt/data
```

**Important:** Incorrect `/etc/fstab` entries can cause boot problems. Always back up the file before editing it.

```bash
sudo cp /etc/fstab /etc/fstab.backup
```

For beginners, understand the configuration first and practise on a separate test filesystem rather than changing your main server's existing entries.

## 7. What Is Unmounting?

**Unmounting** means disconnecting a mounted filesystem from its mount point.

After unmounting, its files are no longer accessible through that mount point until it is mounted again.

To unmount a filesystem:

```bash
sudo umount /mnt/data
```

Notice that the command is `umount`, not `unmount`.

To verify:

```bash
findmnt /mnt/data
```

If the filesystem is no longer mounted, the command will not show a mounted filesystem at that location.

### What If the Filesystem Is Busy?

Sometimes Linux does not allow unmounting because a process is using files or directories on that filesystem.

For example, your terminal may currently be inside `/mnt/data`.

Check which processes are using it:

```bash
sudo fuser -vm /mnt/data
```

Close the applications or terminals using that filesystem, then try unmounting again.

Avoid forcing an unmount unless you understand the consequences.

## 8. Useful Mount Management Commands

| Command | Purpose |
|---|---|
| `lsblk -f` | View disks and filesystems |
| `findmnt` | View mounted filesystems |
| `mount` | Mount a filesystem |
| `umount` | Unmount a filesystem |
| `df -h` | Check mounted storage usage |
| `blkid` | Display filesystem UUIDs |
| `cat /etc/fstab` | View automatic mount configuration |
| `sudo mount -a` | Mount eligible filesystems configured in fstab |
| `sudo findmnt --verify` | Check fstab configuration |

## 9. Why Mounting Matters in DevOps

Mounting is important when managing Linux servers and application storage.

DevOps engineers use mounting to:

- Attach additional storage to servers.
- Store application files on separate partitions.
- Manage database storage.
- Configure automatic mounting after server restarts.
- Access external storage devices.
- Troubleshoot storage-related issues.

For example, an application server may use `/var/www` for application files and a separate mounted filesystem for database backups.

Understanding mounting helps engineers manage storage reliably.

## 10. Key Takeaways

- Mounting makes a filesystem accessible through a directory.
- A mount point is the directory where a filesystem is connected.
- `/etc/fstab` stores automatic mount configuration.
- UUID helps identify filesystems reliably.
- `mount` connects a filesystem.
- `umount` disconnects a mounted filesystem.
- Always verify `/etc/fstab` before restarting a server.
