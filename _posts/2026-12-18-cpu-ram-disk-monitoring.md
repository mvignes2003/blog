---
layout: post
title: "CPU, RAM & Disk Monitoring"
date: 2026-12-18 11:00:00 +0000
categories: [DevOps, Linux Administration]
tags: [linux, monitoring, cpu, ram, disk]
mermaid: true
---

A Linux server runs applications, services, and background processes.

While running, these applications use system resources such as:

- CPU
- RAM
- Disk Space

If these resources are not monitored, a server may become slow or even stop working properly.

In this article, we will learn what CPU, RAM, and Disk usage mean and how to check them in Linux.

## 1. What is Server Monitoring?

Server monitoring means checking the health and performance of a server.

It helps us understand:

- How much CPU is being used.
- How much RAM is available.
- How much disk space is used.
- Whether the server has enough resources to run applications.

For example, if a server runs out of disk space, applications may fail to save files or write logs.

## 2. Understanding CPU Usage

CPU stands for **Central Processing Unit**.

It is the main component that processes instructions and performs calculations.

Think of the CPU as the worker of a computer. It processes the tasks given by applications and the operating system.

### What is CPU Usage?

CPU usage tells us how much of the CPU's processing capacity is currently being used.

For example:

- 10% CPU usage – Low activity.
- 50% CPU usage – Moderate activity.
- 95% CPU usage – High activity.

High CPU usage for a long time may indicate that applications are doing heavy work or that a process is consuming too many resources.

### Check CPU Information

Use the following command:

```bash
lscpu
```

This displays information about the CPU, such as:

- CPU architecture
- Number of CPUs
- CPU model
- Number of cores
- CPU speed

To check the number of available processing units:

```bash
nproc
```

To view detailed CPU information:

```bash
cat /proc/cpuinfo
```

## 3. Understanding RAM and Memory Usage

RAM stands for **Random Access Memory**.

It is temporary memory used by the operating system and running applications.

When you open an application, its required data is loaded into RAM so the CPU can access it quickly.

### What Happens When RAM Is Full?

If available memory becomes very low:

- Applications may become slow.
- The system may use swap memory.
- Applications may fail because of insufficient memory.
- The server may become unresponsive.

Linux also uses available RAM for caching to improve performance. Therefore, low "free" memory does not always mean that the system is running out of memory.

### Check Memory Usage

Use:

```bash
free -h
```

Example output:

```text
               total   used   free   shared  buff/cache  available
Mem:           3.7Gi   1.2Gi  800Mi   100Mi      1.7Gi      2.2Gi
Swap:          2.0Gi   100Mi  1.9Gi
```

Important columns:

- **total** – Total memory available.
- **used** – Memory currently used.
- **free** – Completely unused memory.
- **buff/cache** – Memory used for buffers and cache.
- **available** – Estimated memory available for new applications without swapping.

To view detailed memory information:

```bash
cat /proc/meminfo
```

## 4. Understanding Disk Usage

Disk storage is used to store:

- Operating system files
- Application files
- Database files
- Log files
- Backups and other data

Unlike RAM, disk storage keeps data even after the server is turned off.

### What Happens When Disk Space Is Full?

If a server runs out of disk space:

- Applications may fail to save data.
- Databases may stop accepting writes.
- Log files may not be updated.
- Services may fail or behave unexpectedly.

That is why monitoring disk usage is important.

## 5. Check Disk Space

Use:

```bash
df -h
```

`df` means **Disk Free**.

The `-h` option displays sizes in a human-readable format such as MB and GB.

Example output:

```text
Filesystem      Size  Used  Avail  Use%  Mounted on
/dev/sda1        50G   25G    23G   53%   /
/dev/sda2       100G   40G    55G   43%   /home
```

Important columns:

- **Filesystem** – Disk or partition name.
- **Size** – Total filesystem size.
- **Used** – Space already used.
- **Avail** – Available space.
- **Use%** – Percentage of used space.
- **Mounted on** – Location where the filesystem is mounted.

### Check Inode Usage

Linux also uses something called an **inode** to store information about files and directories.

A filesystem can run out of available inodes even when disk space is still available.

To check inode usage:

```bash
df -i
```

Look at the `IUse%` column to understand how much of the available inode capacity is being used.

## 6. Check Directory Size

Sometimes we need to identify which directory is consuming more disk space.

Use:

```bash
du -sh /var/log
```

Here:

- `du` – Disk Usage.
- `-s` – Displays only the total.
- `-h` – Displays a human-readable size.

To check the size of directories inside `/var`:

```bash
sudo du -h --max-depth=1 /var
```

This helps identify directories that are using more storage.

For example, log files inside `/var/log` may grow over time and consume disk space.

## 7. Identifying Resource Usage

Let's understand how CPU, RAM, and Disk problems can affect a server.

```text
             Linux Server
                  |
        ---------------------
        |         |         |
       CPU       RAM      Disk
        |         |         |
     Processing  Memory   Storage
        |         |         |
     High CPU   Low RAM   Low Space
        |         |         |
     Slow Tasks  Slow Apps  Write Failures
```

Common situations:

| Resource | Possible Problem |
|---|---|
| CPU | Applications become slow due to heavy processing. |
| RAM | Applications may become slow or run out of memory. |
| Disk | Applications may fail to save files or logs. |

Monitoring these resources helps us identify problems before they affect applications.

## 8. Why Resource Monitoring Matters in DevOps

Resource monitoring is an important part of DevOps because applications must run reliably on servers.

DevOps engineers monitor CPU, RAM, and Disk to:

- Identify performance problems.
- Prevent storage-related failures.
- Understand application resource requirements.
- Plan server capacity.
- Maintain application availability.

For example, if a production server continuously uses more than 90% of its disk space, a DevOps engineer should investigate the cause and take appropriate action.

## Key Takeaways

- CPU processes instructions and performs calculations.
- RAM provides temporary memory for running applications.
- Disk stores files, databases, logs, and other data.
- `lscpu` displays CPU information.
- `free -h` displays memory usage.
- `df -h` displays disk space usage.
- `df -i` displays inode usage.
- `du -sh` displays directory size.
- Regular monitoring helps keep Linux servers healthy and reliable.
