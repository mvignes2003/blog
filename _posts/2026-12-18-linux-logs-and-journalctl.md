---
layout: post
title: "Linux Logs and journalctl"
date: 2026-12-18 11:10:00 +0000
categories: [DevOps, Linux Administration]
tags: [linux, logs, journalctl]
mermaid: true
---

A Linux server runs many applications and services in the background.

Sometimes, these applications may fail, services may stop, or unexpected errors may occur.

How do we find out what happened?

Linux records information about system activities in files and a logging system called **systemd journal**.

These records are called **logs**.

In this article, we will learn how to view Linux logs and investigate problems using `journalctl`.

## 1. What Are Linux Logs?

Linux logs are records of events that happen inside a system.

They help us understand what happened on a server.

For example:

- When a service starts or stops.
- When a user logs in.
- When an application encounters an error.
- When the system boots.
- When a scheduled task runs.

### Example

Imagine that an Nginx web server suddenly stops working.

Instead of guessing the reason, we can check its logs to find error messages.

Logs help us understand what happened and where the problem occurred.

## 2. Why Are Logs Important?

Logs are important for:

- Troubleshooting application errors.
- Identifying service failures.
- Monitoring system activities.
- Investigating login attempts.
- Understanding system startup problems.
- Finding the cause of unexpected behaviour.

In DevOps, logs are useful for identifying problems in production environments and maintaining application reliability.

## 3. Understanding the /var/log Directory

Linux commonly stores system and application log files inside:

```bash
/var/log
```

To view the contents:

```bash
ls /var/log
```

To display files with details:

```bash
ls -lh /var/log
```

You may find files and directories such as:

```text
/var/log/
├── syslog
├── auth.log
├── kern.log
├── dpkg.log
├── apt/
├── nginx/
└── journal/
```

The exact files available depend on the Linux distribution and installed services.

### Common Linux Log Files

| Log File | Purpose |
|---|---|
| `/var/log/syslog` | General system messages on Ubuntu |
| `/var/log/auth.log` | Authentication and login-related events on Ubuntu |
| `/var/log/kern.log` | Kernel-related messages on Ubuntu |
| `/var/log/dpkg.log` | Package installation and removal history |
| `/var/log/apt/` | APT package management logs |
| `/var/log/nginx/` | Nginx access and error logs, when configured |

Some distributions use different filenames. For example, RHEL-based systems commonly use `/var/log/messages` and `/var/log/secure`.

## 4. Viewing Log Files

Linux provides several commands to read log files.

### Using cat

The `cat` command displays file contents.

```bash
cat /var/log/syslog
```

For large log files, the output may be difficult to read.

### Using less

The `less` command allows us to read a file page by page.

```bash
sudo less /var/log/syslog
```

Useful keyboard controls:

- Arrow keys – Move up and down.
- Space – Move to the next page.
- `b` – Move to the previous page.
- `/error` – Search for the word `error`.
- `q` – Quit.

### Using tail

The `tail` command displays the last lines of a file.

```bash
sudo tail /var/log/syslog
```

To display the last 50 lines:

```bash
sudo tail -n 50 /var/log/syslog
```

### Follow Logs in Real Time

To watch new log entries as they appear:

```bash
sudo tail -f /var/log/syslog
```

This is useful when checking what happens while starting a service or running an application.

Press `Ctrl + C` to stop following the file.

## 5. Understanding systemd Journal

Modern Linux distributions commonly use **systemd** to manage services and system startup.

systemd also provides a logging system called the **systemd journal**.

The journal collects messages from:

- Linux kernel.
- System services.
- Applications using the system logging interface.
- System startup processes.

Unlike traditional log files, journal entries are stored in a structured format.

The main command used to read these records is:

```bash
journalctl
```

## 6. Introduction to journalctl

`journalctl` is a command used to view and search systemd journal logs.

### View All Journal Logs

```bash
sudo journalctl
```

It displays available journal entries.

Press `q` to exit.

### View the Latest Logs

```bash
sudo journalctl -n 20
```

This displays the latest 20 journal entries.

### Follow Logs in Real Time

```bash
sudo journalctl -f
```

New journal entries appear as they are recorded.

Press `Ctrl + C` to stop.

### View Logs from the Current Boot

```bash
sudo journalctl -b
```

This displays journal entries from the current system boot.

To view logs from the previous boot:

```bash
sudo journalctl -b -1
```

Previous boot logs are available only if the journal has retained them.

## 7. Viewing Service Logs

One of the most useful features of `journalctl` is checking logs for a specific service.

For example, if Nginx is installed:

```bash
sudo journalctl -u nginx
```

Here:

- `-u` means unit.
- `nginx` is the service name.

### View the Latest Nginx Logs

```bash
sudo journalctl -u nginx -n 20
```

### Follow Nginx Logs in Real Time

```bash
sudo journalctl -u nginx -f
```

### View Logs from the Current Boot

```bash
sudo journalctl -u nginx -b
```

This helps us investigate service startup failures and unexpected service behaviour.

Note: Nginx may also maintain its own access and error log files, commonly under `/var/log/nginx/`.

## 8. Checking Error Logs

When troubleshooting, we often need to find error messages instead of reading every log entry.

### Display Error-Level Messages

```bash
sudo journalctl -p err
```

This displays journal messages at error priority and more severe levels.

### View Errors from the Current Boot

```bash
sudo journalctl -p err -b
```

### View Logs from a Specific Time

To check logs from the last hour:

```bash
sudo journalctl --since "1 hour ago"
```

To check logs from a specific date and time:

```bash
sudo journalctl --since "2026-12-20 09:00:00"
```

To check logs within a time range:

```bash
sudo journalctl --since "2026-12-20 09:00:00" --until "2026-12-20 10:00:00"
```

These commands help narrow down when a problem occurred.

## 9. Searching for Specific Messages

We can use `grep` to search for specific words inside traditional log files.

For example:

```bash
sudo grep -i "error" /var/log/syslog
```

Here:

- `grep` searches for matching text.
- `-i` ignores uppercase and lowercase differences.
- `"error"` is the search term.

To search for failed login messages:

```bash
sudo grep -i "failed" /var/log/auth.log
```

The exact message format depends on the distribution and authentication service.

You can also search journal output:

```bash
sudo journalctl | grep -i "error"
```

For larger systems, filtering with `journalctl` options is usually more efficient than reading the entire journal.

## 10. Troubleshooting with Linux Logs

Let's understand how logs help in real situations.

### Situation 1: Nginx Service Is Not Starting

First, check service status:

```bash
sudo systemctl status nginx
```

Then check its logs:

```bash
sudo journalctl -u nginx -n 50
```

Look for error messages that explain why the service failed.

### Situation 2: Investigating Failed Login Attempts

Check authentication logs:

```bash
sudo grep -i "failed" /var/log/auth.log
```

This can help identify failed authentication attempts.

### Situation 3: Investigating System Errors

Check error-level journal messages:

```bash
sudo journalctl -p err -b
```

This helps identify errors recorded during the current boot.

### Situation 4: Watching Application Activity

If an application writes logs to a file, follow that file:

```bash
sudo tail -f /path/to/application.log
```

Replace the example path with the actual application log file.

## 11. Traditional Log Files vs systemd Journal

Linux systems may use both traditional log files and the systemd journal.

| Feature | Traditional Log Files | systemd Journal |
|---|---|---|
| Storage | Text files | Structured journal data |
| Location | Usually `/var/log/` | Managed by systemd |
| Main command | `cat`, `less`, `tail` | `journalctl` |
| Service filtering | Search files manually | `journalctl -u` |
| Time filtering | Search log entries | `--since`, `--until` |
| Real-time monitoring | `tail -f` | `journalctl -f` |

Both approaches are useful, depending on how the application or system records its logs.

## 12. Why Logs Matter in DevOps

Logs are an important part of application monitoring and troubleshooting.

DevOps engineers use logs to:

- Investigate application failures.
- Understand service behaviour.
- Identify authentication problems.
- Troubleshoot deployment issues.
- Monitor production systems.
- Find the cause of unexpected errors.

In larger environments, logs can also be collected and searched using centralized logging platforms.

## Key Takeaways

- Linux logs record system and application events.
- `/var/log` commonly stores traditional log files.
- `less` helps read large log files.
- `tail -f` displays new log entries in real time.
- `journalctl` is used to read systemd journal logs.
- `journalctl -u` filters logs by service.
- `journalctl -b` displays logs from the current boot.
- `journalctl -p err` helps identify error-level messages.
- Logs are essential for troubleshooting Linux servers and applications.
