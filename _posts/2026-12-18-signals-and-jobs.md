---
layout: post
title: "Signals, Jobs & Background Processes"
date: 2026-12-18 10:10:00 +0000
categories: [DevOps, Linux Administration]
tags: [linux, signals, jobs, processes]
mermaid: true
---

In Linux, many commands and applications run as processes.

Sometimes, you may need to:

- Stop a running process.
- Pause a process temporarily.
- Run a command in the background.
- Bring a background process back to the terminal.
- Keep a command running after closing the terminal.

Linux provides signals and job control to manage these tasks.

Let's understand how they work.

## 1. What are Linux Signals?

A **signal** is a message sent to a process to notify it that something has happened or request it to perform an action.

For example:

- Stop a running process.
- Request a process to terminate.
- Forcefully terminate a process.
- Ask a process to reload its configuration.

Linux uses different signals for different purposes.

## 2. Understanding Common Linux Signals

There are many signals in Linux, but some are commonly used in process management.

| Signal | Number | Purpose |
|---|---:|---|
| SIGTERM | 15 | Requests a process to terminate |
| SIGKILL | 9 | Forcefully terminates a process |
| SIGINT | 2 | Interrupts a process |
| SIGHUP | 1 | Traditionally indicates terminal disconnection; some applications use it to reload configuration |
| SIGSTOP | 19* | Suspends a process |
| SIGCONT | 18* | Resumes a stopped process |

*Signal numbers for SIGSTOP and SIGCONT can differ between architectures.*

Let's understand the important signals.

**SIGTERM**

Requests a process to stop gracefully.

```bash
kill -TERM 1500
```

The process can handle this signal and perform cleanup before exiting.

**SIGKILL**

Forcefully terminates a process.

```bash
kill -9 1500
```

The process cannot catch or ignore this signal.

Use it only when normal termination does not work.

**SIGINT**

Interrupts a running process.

You commonly send this signal by pressing:

```text
Ctrl + C
```

**SIGHUP**

Originally used to indicate that a terminal connection has been disconnected.

Some applications also use it to reload their configuration.

For example, certain services support:

```bash
kill -HUP 1500
```

The exact behavior depends on the application.

## 3. Viewing Available Signals Using kill -l

Linux provides the `kill -l` command to list available signal names and numbers.

Run:

```bash
kill -l
```

To check a particular signal:

```bash
kill -l TERM
```

Output:

```text
15
```

This shows that SIGTERM has signal number 15 on this system.

## 4. Sending Signals Using kill

The `kill` command sends a signal to a process using its PID.

Let's start a sample process:

```bash
sleep 300 &
```

Find its process ID:

```bash
pgrep -a sleep
```

Suppose the output is:

```text
1500 sleep 300
```

Send a termination signal:

```bash
kill -TERM 1500
```

Check whether the process is still running:

```bash
ps -p 1500
```

If the process does not stop and you need to forcefully terminate it:

```bash
kill -KILL 1500
```

**Important:** Always try SIGTERM before SIGKILL.

## 5. Understanding Jobs in Linux

A **job** is a command or process managed by your current shell.

Linux shell job control allows you to:

- Run commands in the background.
- Suspend running jobs.
- Resume suspended jobs.
- Bring background jobs to the foreground.

For example:

```bash
sleep 300
```

This runs in the foreground.

Your terminal waits until the command finishes.

You can manage this command using job control.

## 6. Running Commands in the Background

Normally, commands run in the foreground.

To run a command in the background, add `&` at the end.

Example:

```bash
sleep 300 &
```

You may see output similar to:

```text
[1] 1500
```

Here:

- `1` – Job number.
- `1500` – Process ID.

Your terminal is now available for other commands.

For example:

```bash
date
```

You can execute another command while `sleep` continues running.

## 7. Checking Background Jobs Using jobs

The `jobs` command displays jobs managed by the current shell.

Run:

```bash
jobs
```

Example output:

```text
[1]+ Running    sleep 300 &
```

This indicates that job number 1 is running in the background.

To display process IDs along with job information:

```bash
jobs -l
```

**Note:** The `jobs` command displays jobs belonging to the current shell. It does not list every running process on the system.

## 8. Suspending a Running Process Using Ctrl + Z

Sometimes, you may want to temporarily pause a foreground command.

Linux provides a keyboard shortcut:

```text
Ctrl + Z
```

Let's try:

```bash
sleep 300
```

While the command is running, press `Ctrl + Z`.

You may see:

```text
[1]+ Stopped    sleep 300
```

The process is now suspended.

It has not been terminated.

You can check its status:

```bash
jobs
```

## 9. Moving a Suspended Job to the Background Using bg

After suspending a process, you can resume it in the background using `bg`.

Example:

```bash
bg
```

Output:

```text
[1]+ sleep 300 &
```

Now the job continues running in the background.

To check:

```bash
jobs
```

You can also specify a particular job number:

```bash
bg %1
```

Here, `%1` refers to job number 1.

## 10. Bringing a Background Job to the Foreground Using fg

You can bring a background job back to the foreground using `fg`.

Example:

```bash
fg
```

This brings the current background job to the foreground.

To bring a specific job:

```bash
fg %1
```

Now the terminal waits for that command again.

You can press `Ctrl + C` to interrupt it.

## 11. Understanding Job Control Flow

The following diagram shows how foreground and background job management works.

```mermaid
flowchart TD
    A["Start Command"] --> B["Foreground Process"]
    B -->|"Press Ctrl + Z"| C["Suspended Job"]
    C -->|"bg"| D["Background Job"]
    D -->|"fg"| B
    B -->|"Press Ctrl + C"| E["Process Interrupted"]
    D -->|"Process Finishes"| F["Completed"]
```

This is the basic job control flow in a Linux terminal.

## 12. Running Commands with nohup

Normally, a background process started from a terminal may receive a hangup signal when the terminal closes.

This can cause the process to stop.

Linux provides a command called `nohup`.

`nohup` stands for **No Hangup**.

It helps a command continue running when the terminal session ends.

Example:

```bash
nohup sleep 300 &
```

By default, output is written to a file named:

```text
nohup.out
```

To save output in a specific file:

```bash
nohup sleep 300 > output.log 2>&1 &
```

Here:

- `nohup` – Helps the command ignore hangup signals.
- `sleep 300` – Command to execute.
- `>` – Redirects standard output to a file.
- `2>&1` – Redirects error output to the same destination as standard output.
- `&` – Runs the command in the background.

You can check the process using:

```bash
pgrep -a sleep
```

**Important:** `nohup` does not automatically manage or restart applications. For long-running production services, systemd or another service manager is generally more appropriate.

## 13. Background Processes vs nohup vs systemd

These methods are used for different purposes.

| Method | Purpose |
|---|---|
| `command &` | Runs a command in the background |
| `nohup command &` | Helps a command continue after terminal disconnection |
| `systemd` | Manages long-running system services |

For example:

- Use `&` for simple background commands.
- Use `nohup` for commands that should continue after terminal disconnection.
- Use `systemd` to manage production services.

## 14. Why Signals and Job Management Matter in DevOps

DevOps engineers frequently work with running applications and Linux servers.

Understanding signals and job control is useful when:

- Stopping an application safely.
- Troubleshooting unresponsive processes.
- Running long commands in the background.
- Managing terminal-based tasks.
- Understanding process termination.
- Working with application services.

For example, when updating an application, you may need to stop an existing process before starting a new one.

Understanding signals helps you manage these operations safely.

## Key Takeaways

- A signal is a message sent to a process.
- SIGTERM requests graceful termination.
- SIGKILL forcefully terminates a process.
- SIGINT interrupts a process.
- `kill -l` lists available signals.
- `&` runs a command in the background.
- `jobs` displays jobs managed by the current shell.
- `Ctrl + Z` suspends a foreground job.
- `bg` resumes a suspended job in the background.
- `fg` brings a background job to the foreground.
- `nohup` helps a command continue after terminal disconnection.
- systemd is generally preferred for managing production services.
```

