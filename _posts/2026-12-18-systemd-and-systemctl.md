---
layout: post
title: "systemd and systemctl"
date: 2026-12-18 10:15:00 +0000
categories: [DevOps, Linux Administration]
tags: [linux, systemd, systemctl, services]
mermaid: true
---

In Linux, many applications need to run continuously in the background.

For example:

- Web servers.
- Database servers.
- SSH services.
- Monitoring applications.
- Network services.

These applications are commonly managed as **services**.

Linux uses a system manager called `systemd` to start and manage many of these services.

The `systemctl` command helps administrators control them.

Let's understand how they work.

## 1. What is a Service in Linux?

A **service** is a program that runs in the background to provide a particular function.

For example:

| Service | Purpose |
|---|---|
| SSH | Allows remote access to a Linux server |
| Nginx | Serves websites and web applications |
| MySQL | Manages databases |
| Cron | Runs scheduled tasks |
| Docker | Manages containers |

Services can run without requiring a user to keep a terminal open.

For example, an Nginx service can continue running in the background and serve website requests.

## 2. What is systemd?

`systemd` is a system and service manager used by many modern Linux distributions, including Ubuntu.

It is usually the first user-space process started during Linux boot.

Its Process ID (PID) is normally `1`.

systemd helps manage:

- System startup.
- Background services.
- Service dependencies.
- System targets.
- Logging integration.
- Automatic service startup.

To check whether systemd is running as PID 1:

```bash
ps -p 1 -o comm=
```

Expected output on a system using systemd:

```text
systemd
```

## 3. Understanding systemd Architecture

When Linux starts, systemd manages the startup of many system components and services.

The following diagram shows a simplified view.

```mermaid
flowchart TD
    A["Linux Kernel"] --> B["systemd (PID 1)"]
    B --> C["System Services"]
    B --> D["System Targets"]
    C --> E["SSH Service"]
    C --> F["Nginx Service"]
    C --> G["Database Service"]
    D --> H["Multi-user Environment"]
    D --> I["Graphical Environment"]
```

This is a simplified representation of how systemd manages system services and startup targets.

## 4. What are systemd Units?

systemd manages different system resources using configuration objects called **units**.

A unit describes something that systemd can manage.

Common unit types include:

| Unit Type | Purpose |
|---|---|
| `.service` | Manages background services |
| `.target` | Groups units for a particular system state |
| `.timer` | Runs scheduled tasks |
| `.socket` | Manages communication sockets |
| `.mount` | Manages filesystem mount points |
| `.device` | Represents devices |

For example:

```text
nginx.service
```

This is a service unit used to manage Nginx.

## 5. What is systemctl?

`systemctl` is the command-line tool used to communicate with systemd.

It helps administrators manage services and other systemd units.

You can use `systemctl` to:

- Start services.
- Stop services.
- Restart services.
- Check service status.
- Enable services at boot.
- Disable services at boot.

Most administrative service operations require `sudo`.

## 6. Checking Service Status

Let's use Nginx as an example.

First, make sure Nginx is installed:

```bash
sudo apt install nginx
```

Check its status:

```bash
sudo systemctl status nginx
```

You may see output similar to:

```text
nginx.service - A high performance web server
     Loaded: loaded
     Active: active (running)
```

Important status information:

- `Loaded` – Whether systemd has loaded the unit definition.
- `Active` – Current service state.
- `running` – Service is currently running.

Common service states include:

- `active (running)` – Service is running.
- `inactive (dead)` – Service is not running.
- `failed` – Service encountered an error.

To check only whether a service is active:

```bash
systemctl is-active nginx
```

## 7. Starting a Service

If a service is stopped, you can start it using `systemctl start`.

Example:

```bash
sudo systemctl start nginx
```

Check the status:

```bash
sudo systemctl status nginx
```

If everything works correctly, you should see:

```text
active (running)
```

## 8. Stopping a Service

To stop a running service:

```bash
sudo systemctl stop nginx
```

Check its status:

```bash
systemctl is-active nginx
```

It should report:

```text
inactive
```

Stopping a service does not uninstall the application.

It only stops the running service.

## 9. Restarting and Reloading Services

Sometimes, you may change an application's configuration.

You may need to restart or reload its service.

### Restarting a Service

The `restart` command stops and starts a service again.

```bash
sudo systemctl restart nginx
```

Use this when an application needs a complete service restart.

### Reloading a Service

Some services support reloading their configuration without a full restart.

```bash
sudo systemctl reload nginx
```

For Nginx, you can validate the configuration before reloading:

```bash
sudo nginx -t
```

If the configuration test succeeds, reload the service:

```bash
sudo systemctl reload nginx
```

**Important:** Not every service supports reload. Check the service documentation before using it.

## 10. Enabling and Disabling Services

Sometimes, you want a service to start automatically whenever Linux boots.

systemd provides `enable` and `disable` commands.

### Enabling a Service

```bash
sudo systemctl enable nginx
```

This configures Nginx to start automatically during boot.

### Disabling a Service

```bash
sudo systemctl disable nginx
```

This removes its automatic startup configuration.

**Important:** `enable` does not necessarily start a service immediately.

Similarly, `disable` does not stop a service that is already running.

You can combine actions when needed:

```bash
sudo systemctl enable --now nginx
```

This enables and starts the service.

To disable and stop it:

```bash
sudo systemctl disable --now nginx
```

## 11. Checking Failed Services

Sometimes, a service may fail to start because of:

- Incorrect configuration.
- Missing files.
- Port conflicts.
- Permission problems.
- Missing dependencies.

To list failed units:

```bash
systemctl --failed
```

To inspect a particular service:

```bash
sudo systemctl status nginx
```

This displays information about the service and may show recent error messages.

You can also inspect its logs:

```bash
sudo journalctl -u nginx
```

This helps identify why a service failed.

## 12. Understanding Service Logs

Linux uses a logging system called `journald` to collect logs from systemd-managed services and other system components.

The `journalctl` command allows you to read these logs.

To view Nginx logs:

```bash
sudo journalctl -u nginx
```

To view recent log entries:

```bash
sudo journalctl -u nginx -n 20
```

To follow logs continuously:

```bash
sudo journalctl -u nginx -f
```

Press `Ctrl + C` to stop following the logs.

These commands are useful when troubleshooting service problems.

## 13. Listing Services

You can list loaded service units using:

```bash
systemctl list-units --type=service
```

To list active services:

```bash
systemctl list-units --type=service --state=running
```

To list installed service unit files and their enablement status:

```bash
systemctl list-unit-files --type=service
```

These commands help administrators understand which services are available and running.

## 14. Why systemd Matters in DevOps

DevOps engineers frequently manage applications running on Linux servers.

systemd is important when:

- Starting application services.
- Restarting web servers.
- Managing database services.
- Configuring automatic service startup.
- Troubleshooting failed services.
- Checking application logs.

For example, after deploying a web application, you may need to restart its service to apply configuration changes.

Understanding systemd and systemctl helps you manage Linux applications reliably.

## Key Takeaways

- A service is a background program that provides a function.
- systemd manages system startup and services.
- systemd normally runs as PID 1.
- Units represent resources managed by systemd.
- `systemctl` controls systemd units.
- `systemctl status` checks service status.
- `systemctl start` starts a service.
- `systemctl stop` stops a service.
- `systemctl restart` restarts a service.
- `systemctl reload` reloads supported service configurations.
- `systemctl enable` configures automatic startup.
- `journalctl` displays system and service logs.
