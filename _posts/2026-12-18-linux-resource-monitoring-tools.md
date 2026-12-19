---
layout: post
title: "top, htop, free, vmstat & iostat"
date: 2026-12-18 11:05:00 +0000
categories: [DevOps, Linux Administration]
tags: [linux, monitoring, top, htop]
mermaid: true
---

In the previous article, we learned how to check CPU, RAM, and Disk usage in Linux.

Linux also provides several monitoring tools that help us understand system performance in more detail.

These tools help us identify:

- Which process is using more CPU.
- How much memory is available.
- Whether the system is using swap memory.
- Whether disk operations are slow.
- Whether the server is under heavy load.

In this article, we will learn five useful Linux monitoring tools:

- `top`
- `htop`
- `free`
- `vmstat`
- `iostat`

## 1. Understanding top

`top` is a Linux command used to monitor running processes and system resource usage in real time.

It displays information about CPU, memory, and running processes.

### Run top

```bash
top
```

The output contains two main sections:

**System Summary**

Displays information such as:

- System uptime
- Load average
- Number of running processes
- CPU usage
- Memory usage
- Swap usage

**Process List**

Displays information about individual processes.

Important columns:

| Column | Meaning |
|---|---|
| PID | Process ID |
| USER | User running the process |
| PR | Process priority |
| NI | Nice value |
| VIRT | Virtual memory size |
| RES | Physical memory currently used |
| %CPU | CPU usage |
| %MEM | Memory usage |
| COMMAND | Process name or command |

### Useful top Keyboard Shortcuts

While `top` is running:

- `P` – Sort processes by CPU usage.
- `M` – Sort processes by memory usage.
- `T` – Sort by CPU time.
- `k` – Send a signal to a process.
- `q` – Quit top.

### Example

If a server becomes slow, run:

```bash
top
```

Press `P` to identify processes using more CPU.

Press `M` to identify processes using more memory.

This helps us find resource-heavy processes.

## 2. Understanding htop

`htop` is an interactive process monitoring tool.

It provides a more user-friendly display than `top`.

It displays:

- CPU usage with visual bars.
- Memory and swap usage.
- Running processes.
- Process IDs.
- Resource usage for individual processes.

### Install htop

On Ubuntu or Debian:

```bash
sudo apt update
sudo apt install htop
```

### Run htop

```bash
htop
```

You can navigate through processes using the keyboard or mouse.

### Useful htop Shortcuts

- `F3` – Search for a process.
- `F4` – Filter processes.
- `F5` – Display processes in tree view.
- `F6` – Change sorting.
- `F9` – Send a signal to a process.
- `F10` – Quit htop.

### top vs htop

| Feature | top | htop |
|---|---|---|
| Interface | Text-based | Interactive and visual |
| CPU display | Text values | Visual bars |
| Process navigation | Keyboard | Keyboard and mouse |
| Installation | Usually pre-installed | Usually requires installation |
| Resource usage | Lightweight | Generally lightweight |

Both tools are useful for monitoring Linux processes.

## 3. Understanding free

`free` is used to check RAM and swap memory usage.

### Run free

```bash
free
```

For a human-readable output:

```bash
free -h
```

Example output:

```text
               total   used   free   shared  buff/cache  available
Mem:           3.7Gi   1.2Gi  800Mi   100Mi      1.7Gi      2.2Gi
Swap:          2.0Gi   100Mi  1.9Gi
```

### Understanding the Output

- **total** – Total memory.
- **used** – Memory currently in use.
- **free** – Completely unused memory.
- **shared** – Memory mainly used by shared memory mechanisms.
- **buff/cache** – Memory used for buffers and cache.
- **available** – Estimated memory available for new applications.

### Check Memory Continuously

```bash
free -h -s 2
```

Here:

- `-h` – Human-readable output.
- `-s 2` – Refreshes the output every 2 seconds.

Press `Ctrl + C` to stop.

### Check Swap Usage

Swap is disk space used as additional virtual memory when RAM is under pressure.

To check swap information:

```bash
swapon --show
```

If the system frequently uses a large amount of swap, investigate whether it has enough RAM or whether an application is consuming too much memory.

Remember: using some swap does not automatically mean there is a problem.

## 4. Understanding vmstat

`vmstat` stands for **Virtual Memory Statistics**.

It displays information about:

- Processes
- Memory
- Swap
- CPU activity
- System input and output

It helps us understand overall system performance.

### Run vmstat

```bash
vmstat
```

To monitor continuously:

```bash
vmstat 2
```

This displays updated statistics every 2 seconds.

To display five reports with a 2-second interval:

```bash
vmstat 2 5
```

### Important vmstat Columns

| Column | Meaning |
|---|---|
| r | Processes waiting for CPU time |
| b | Processes waiting in uninterruptible sleep |
| swpd | Used swap memory |
| free | Unused memory |
| si | Memory swapped in per second |
| so | Memory swapped out per second |
| bi | Blocks received from a block device |
| bo | Blocks sent to a block device |
| us | CPU time used by user processes |
| sy | CPU time used by system processes |
| id | CPU idle time |
| wa | CPU time waiting for I/O |

### Understanding CPU Values

- `us` – CPU time spent running user processes.
- `sy` – CPU time spent running kernel operations.
- `id` – CPU idle time.
- `wa` – CPU time waiting for I/O operations.

If `wa` stays high, investigate whether storage operations are slowing down the system.

If `si` and `so` continuously show significant activity, investigate memory pressure and swap usage.

Press `Ctrl + C` to stop continuous monitoring.

## 5. Understanding iostat

`iostat` stands for **Input/Output Statistics**.

It is used to monitor CPU and disk input/output performance.

It helps identify whether storage devices are handling too many operations or experiencing high I/O wait.

### Install iostat

On Ubuntu or Debian, install the `sysstat` package:

```bash
sudo apt update
sudo apt install sysstat
```

The `iostat` command is included in this package.

### Run iostat

```bash
iostat
```

To display extended disk statistics:

```bash
iostat -x
```

To monitor continuously every 2 seconds:

```bash
iostat -x 2
```

### Important iostat Columns

| Column | Meaning |
|---|---|
| Device | Disk device name |
| r/s | Read operations per second |
| w/s | Write operations per second |
| rkB/s | Kilobytes read per second |
| wkB/s | Kilobytes written per second |
| await | Average I/O request time in milliseconds |
| %util | Percentage of time the device was busy handling I/O |

### Understanding Disk Performance

For example:

- High read activity may indicate frequent data reading.
- High write activity may indicate frequent data writing.
- High `await` may indicate storage delays.
- High `%util` may indicate a busy storage device.

Do not judge disk performance using only `%util`. Its meaning depends on the storage device and workload.

## 6. Choosing the Right Monitoring Tool

Each tool helps us investigate a different aspect of server performance.

| Tool | Main Purpose |
|---|---|
| `top` | Monitor running processes |
| `htop` | Interactive process monitoring |
| `free` | Check RAM and swap usage |
| `vmstat` | Monitor memory, CPU and system activity |
| `iostat` | Monitor disk input/output performance |

## 7. Common Server Monitoring Situations

Let's understand how these tools can help when a Linux server has performance problems.

### Situation 1: Server is Running Slowly

Start with:

```bash
top
```

Check whether one or more processes are consuming high CPU.

### Situation 2: Applications Are Running Out of Memory

Run:

```bash
free -h
```

Check the available memory and swap usage.

You can also use:

```bash
vmstat 2 5
```

to investigate memory and swap activity.

### Situation 3: Disk Operations Are Slow

Run:

```bash
iostat -x 2
```

Check disk activity, `await`, and `%util`.

### Situation 4: You Want to Monitor Everything Interactively

Run:

```bash
htop
```

It provides a convenient view of CPU, memory, and running processes.

## 8. Why These Tools Matter in DevOps

DevOps engineers need to monitor server performance to keep applications running reliably.

These tools help them:

- Identify high CPU usage.
- Find memory-consuming processes.
- Investigate swap activity.
- Detect storage performance problems.
- Troubleshoot slow applications.
- Understand server resource requirements.

For example, if a production application becomes slow, a DevOps engineer can use `top`, `free`, `vmstat`, and `iostat` to investigate possible resource-related problems.

## Key Takeaways

- `top` monitors running processes and resource usage.
- `htop` provides an interactive monitoring interface.
- `free` displays RAM and swap usage.
- `vmstat` provides CPU, memory, swap, and system activity statistics.
- `iostat` monitors disk input/output performance.
- These tools help identify and troubleshoot Linux server performance problems.
