---
layout: post
title: "Linux Process Management"
date: 2026-12-18 10:05:00 +0000
categories: [DevOps, Linux Administration]
tags: [linux, processes]
mermaid: true
---

When you run an application or execute a command in Linux, the operating system creates a process to perform that task.

For example:

- Running a web server.
- Executing a shell command.
- Starting a database service.
- Running a background application.

Linux manages many processes at the same time.

As a Linux administrator, you should know how to view, monitor, and manage these processes.

Let's understand how process management works.

## 1. What is a Process?

A **process** is a running instance of a program.

For example, when you execute:

```bash
sleep 100
```

Linux starts a process that runs the `sleep` command for 100 seconds.

Similarly, when you start a web server, Linux runs it as one or more processes.

**Program vs Process**

- Program – A file containing instructions.
- Process – A program that is currently running.

A program becomes a process when it is executed.

## 2. Understanding PID and PPID

Every process in Linux has a unique identification number called a **PID (Process ID)**.

Linux uses this number to identify and manage processes.

**PPID** stands for Parent Process ID.

It identifies the process that created another process.

For example:

```text
Parent Process
      |
      | Creates
      v
Child Process
```

To view process IDs:

```bash
ps
```

To display detailed process information:

```bash
ps -ef
```

Example output:

```text
UID       PID   PPID  C STIME TTY      TIME CMD
root        1      0  0 09:00 ?        00:00:02 systemd
vignesh  1250   1200  0 10:00 pts/0    00:00:00 bash
vignesh  1300   1250  0 10:05 pts/0    00:00:00 sleep 100
```

Here:

- PID – Process ID.
- PPID – Parent Process ID.
- UID – User who owns the process.
- CMD – Command that started the process.

The values above are examples and will differ on your system.

## 3. How Linux Creates Processes

When a command is executed, Linux creates a process to run it.

For example:

```bash
sleep 100
```

The shell starts the command as a process.

You can see the running process using:

```bash
ps -ef | grep sleep
```

Here:

- `ps -ef` displays running processes.
- `|` sends the output to another command.
- `grep sleep` searches for lines containing `sleep`.

This helps identify a particular process.

## 4. Foreground and Background Processes

Linux processes can run in the foreground or background.

### Foreground Process

A foreground process runs directly in your terminal.

Example:

```bash
sleep 100
```

Your terminal waits until the command finishes.

You cannot enter another command in that terminal while it is running.

Press `Ctrl + C` to interrupt it.

### Background Process

A background process runs without blocking your terminal.

To start a command in the background, add `&` at the end.

Example:

```bash
sleep 100 &
```

Linux starts the process in the background and returns control to your terminal.

You can continue entering other commands.

**Note:** Background jobs started this way are still associated with your terminal session. They are not automatically permanent server services.

## 5. Viewing Running Processes Using ps

Linux provides the `ps` command to display process information.

**View processes in the current terminal:**

```bash
ps
```

**View all running processes:**

```bash
ps -ef
```

**View processes in a detailed format:**

```bash
ps aux
```

**Find a particular process:**

```bash
ps -ef | grep nginx
```

This helps you identify whether a particular application is running.

## 6. Monitoring Processes Using top

The `top` command displays running processes and system resource usage in real time.

Run:

```bash
top
```

It displays information such as:

- CPU usage.
- Memory usage.
- Running processes.
- Process IDs.
- Process owners.
- Process states.

You can use `top` to identify processes consuming high CPU or memory.

To exit `top`, press:

```text
q
```

This is useful when a Linux server becomes slow and you need to identify resource-consuming processes.

## 7. Finding Processes Using pgrep and pidof

Sometimes, you need to find the PID of a specific application.

Linux provides commands for this purpose.

### Using pgrep

`pgrep` searches for processes by name.

Example:

```bash
pgrep nginx
```

This displays the PIDs of matching Nginx processes.

To display process names along with their PIDs:

```bash
pgrep -a nginx
```

### Using pidof

`pidof` finds the process ID of a running program.

Example:

```bash
pidof nginx
```

Both commands help identify running processes without searching through the entire process list.

## 8. Managing Processes Using kill

Linux provides the `kill` command to send a signal to a process.

A signal is a message sent to a process to request an action, such as stopping it.

For example, first start a process:

```bash
sleep 100 &
```

Find its PID:

```bash
pgrep -a sleep
```

Suppose the PID is `1500`.

Send a termination request:

```bash
kill 1500
```

By default, `kill` sends the `SIGTERM` signal.

It asks the process to terminate gracefully.

To check whether the process is still running:

```bash
ps -p 1500
```

**Forcefully terminate a process:**

```bash
kill -9 1500
```

This sends `SIGKILL`, which cannot be caught or ignored by the process.

**Important:** Always try normal termination first. Use `kill -9` only when necessary because the process cannot perform its normal cleanup.

## 9. Stopping Processes Using killall and pkill

Linux also provides commands to stop processes by name.

### Using killall

`killall` sends a signal to processes matching a specified name.

Example:

```bash
killall sleep
```

This sends the default termination signal to matching `sleep` processes.

### Using pkill

`pkill` also sends signals to processes based on their names or other matching criteria.

Example:

```bash
pkill nginx
```

To send a specific signal:

```bash
pkill -TERM nginx
```

**Important:** These commands may affect multiple matching processes. Check the target processes before using them, especially on production servers.

## 10. Process Priority Using nice and renice

Linux allows processes to have different scheduling priorities.

The `nice` value helps control how the CPU scheduler treats a process relative to other processes.

Its normal range is:

```text
-20 to 19
```

- `-20` – Higher scheduling priority.
- `19` – Lower scheduling priority.
- `0` – Default nice value.

### Using nice

To start a process with a lower scheduling priority:

```bash
nice -n 10 sleep 100 &
```

This starts the process with a nice value of `10`.

### Using renice

`renice` changes the nice value of an existing process.

For example:

```bash
sudo renice 15 -p 1500
```

This changes the nice value of PID `1500` to `15`.

To check the nice value:

```bash
ps -o pid,ni,comm -p 1500
```

**Note:** Changing a process to a higher scheduling priority may require administrator privileges. Nice values influence CPU scheduling; they do not directly reserve or limit CPU usage.

## 11. Understanding Process States

Linux processes can have different states while running.

Common process states include:

| State | Meaning |
|---|---|
| R | Running or ready to run |
| S | Interruptible sleep |
| D | Uninterruptible sleep |
| T | Stopped or traced |
| Z | Zombie process |
| I | Idle kernel thread |

To view process states:

```bash
ps -eo pid,ppid,stat,comm
```

### What is a Zombie Process?

A zombie process is a process that has finished execution but whose parent process has not yet collected its exit status.

It no longer performs normal work, but its process table entry remains until the parent handles it.

You may see the `Z` state in the process list.

### What is an Uninterruptible Sleep Process?

A process in the `D` state is usually waiting for a particular system operation, commonly related to input/output.

For example, it may be waiting for disk access.

This state can sometimes indicate a storage or hardware problem if it continues for a long time.

## 12. Why Process Management Matters in DevOps

DevOps engineers regularly manage applications and services running on Linux servers.

Process management is important when:

- Checking whether an application is running.
- Finding applications consuming high CPU.
- Investigating memory usage.
- Stopping unresponsive processes.
- Monitoring server performance.
- Troubleshooting application problems.

For example, if an application becomes slow, a DevOps engineer may use `top` and `ps` to identify processes consuming system resources.

Understanding process management makes server troubleshooting easier.

## Key Takeaways

- A process is a running instance of a program.
- PID identifies a process.
- PPID identifies its parent process.
- `ps` displays process information.
- `top` monitors processes and resource usage.
- `pgrep` and `pidof` help find process IDs.
- `kill` sends signals to processes.
- `killall` and `pkill` help manage processes by name.
- `nice` and `renice` manage process scheduling priority.
- Understanding process states helps troubleshoot Linux servers.
