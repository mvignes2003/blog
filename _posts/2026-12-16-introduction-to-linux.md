---
layout: post
title: "Introduction to Linux"
date: 2026-12-16 10:00:00 +0000
categories: [DevOps, Linux Administration]
tags: [linux, fundamentals]
mermaid: true
---

Linux is one of the most widely used operating systems in the world.

It is used to run websites, applications, servers, and many other computer systems.

If you want to learn DevOps, understanding Linux is an important first step because many applications run on Linux servers.

In this article, let's understand Linux from the beginning.

## 1. What is Linux?

Linux is an **Operating System (OS)**.

An operating system is the main software that manages a computer. It helps other programs use the computer's hardware, such as the processor, memory, and storage.

For example, when you open a file, use an application, or connect to the internet, the operating system helps manage these activities.

Some commonly used operating systems are:

- Windows
- macOS
- Linux

Linux is different because it is open source. This means its source code is publicly available, and people can study, modify, and share it according to its license.

## 2. Why Do We Use Linux?

Linux is popular because it offers several useful features.

| Feature | Explanation |
|---|---|
| Free and Open Source | People can use, study, and modify its source code. |
| Stable | It can run for long periods without frequent restarts. |
| Secure | It provides controls to manage users and access to files. |
| Lightweight | Some versions can run with limited computer resources. |
| Customizable | Users can configure it according to their needs. |
| Automation | Repeated tasks can be performed automatically using commands and scripts. |

**Example:**

A company can use a Linux computer to run its website continuously. The administrator can manage the system, install software, and monitor its performance.

## 3. Where Is Linux Used?

Linux is used in many areas of technology.

| Area | How Linux Is Used |
|---|---|
| Servers | Running websites and applications. |
| Cloud Computing | Running computers and services over the internet. |
| DevOps | Managing servers and deploying applications. |
| Supercomputers | Performing complex scientific calculations. |
| Smart Devices | Powering devices such as routers and other electronic equipment. |
| Personal Computers | Running a computer as an alternative to Windows. |

**Example:**

When you visit a website, your browser sends a request to a computer called a server. That server may use Linux to run the website and send the requested information back to your browser.

## 4. Why Is Linux Important for DevOps?

DevOps is a way of working where software development and IT operations teams work together to build, release, and maintain applications.

Linux is important because many servers used to run applications are powered by Linux.

A DevOps engineer uses Linux to:

- Manage files and folders.
- Install and update software.
- Create and manage user accounts.
- Control running applications and services.
- Check memory, processor, and disk usage.
- Configure network connections.
- Deploy applications.
- Automate repeated tasks.

**Real-World Example:**

Imagine you have developed a website and want to make it available on the internet.

You may need to:

1. Prepare a computer to run the website.
2. Install the software required by the website.
3. Place the website files on that computer.
4. Configure the application.
5. Start the application.
6. Check whether the website is working correctly.

Linux helps you perform and manage these tasks.

## 5. Linux vs Windows

Linux and Windows are both operating systems. They help computers run applications and manage hardware.

However, they have some differences.

| Feature | Linux | Windows |
|---|---|---|
| Source Code | Open Source | Proprietary |
| Interface | Graphical and Command Line | Graphical and Command Line |
| Server Usage | Widely used | Also widely used |
| Customization | Highly customizable | More restricted |
| Administration | Commonly uses terminal commands | Commonly uses graphical tools and PowerShell |
| Automation | Supports shell scripts and other tools | Supports PowerShell scripts and other tools |

There are two common ways to interact with an operating system:

**Graphical Interface:** You interact with the computer using windows, buttons, menus, and a mouse.

**Command Line:** You interact with the computer by typing instructions instead of clicking buttons.

Linux supports both methods. However, server administrators commonly use the command line because it makes remote management and automation easier.

## 6. What Is a Linux Server?

A server is a computer that provides information or services to other computers over a network.

A **Linux Server** is simply a computer that uses Linux as its operating system and provides these services.

For example:

- A web server provides website content.
- A database server stores and manages application data.
- A file server allows users to access shared files.

A Linux server does not always need a monitor, keyboard, or mouse. An administrator can manage it from another computer through a network.

We will learn how to connect to another Linux computer remotely in a later topic.

## 7. Your First Linux Commands

Now let's explore your Ubuntu Server.

Ubuntu is a Linux-based operating system. Since Ubuntu Server is already installed, we can use it to understand some basic Linux commands.

Open your terminal and execute these commands one by one.

### Check the Current User

```bash
whoami
```

This command displays the username currently logged into your Linux system.

### Check the Linux System Information

```bash
uname -a
```

This displays basic information about your Linux system, including its kernel version and hardware architecture.

The **Kernel** is the core part of an operating system. It manages communication between software and computer hardware.

### Check the Ubuntu Version

```bash
cat /etc/os-release
```

This displays information about your installed operating system, including its name and version.

### Check the Current Location

```bash
pwd
```

This displays the full path of the directory you are currently working in.

A **Directory** is another name for a folder in Linux.

### Check System Uptime

```bash
uptime
```

This displays how long your computer has been running since its last startup.

### Check Memory Usage

```bash
free -h
```

This displays how much memory is being used and how much is available.

**RAM (Random Access Memory)** is temporary memory used by a computer to run programs.

### Check Disk Space

```bash
df -h
```

This displays the used and available storage space on your system.

**Disk Space** refers to the storage capacity available for files, applications, and other data.

## 8. Key Takeaways

- Linux is an operating system used to manage computers and run applications.
- It is open source and highly customizable.
- Linux is widely used in servers and cloud computing.
- Many DevOps tasks involve managing Linux servers.
- Learning basic commands is the first step towards Linux administration.
- Practical experience is important for understanding Linux.
