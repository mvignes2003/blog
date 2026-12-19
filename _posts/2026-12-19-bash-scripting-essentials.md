---
layout: post
title: "Bash Scripting Essentials"
date: 2026-12-19 13:00:00 +0000
categories: [DevOps, Linux Administration]
tags: [linux, bash, scripting]
mermaid: true
---

In Linux, we often use commands to perform different tasks.

For example:

- Checking disk space.
- Monitoring system information.
- Creating directories.
- Managing files.
- Checking running services.

But what if we need to execute several commands repeatedly?

Running each command manually takes time.

Instead, we can write multiple commands in a file and execute them together.

This is called **Bash Scripting**.

Let's understand it step by step.

## 1. What Is Bash?

**Bash** stands for **Bourne Again Shell**.

It is a command-line shell commonly used in Linux.

A shell allows users to interact with the operating system by entering commands.

For example:

```bash
pwd
```

This displays the current working directory.

```bash
ls
```

This displays files and directories.

```bash
date
```

This displays the current date and time.

Bash reads these commands and executes them.

## 2. What Is Bash Scripting?

Bash scripting means writing multiple Linux commands inside a file and executing them as a script.

A Bash script is usually saved with the `.sh` extension.

For example:

```text
backup.sh
monitor.sh
deploy.sh
```

Instead of typing commands one by one, we can run the script whenever we need it.

### Simple Example

Without a script:

```bash
date
whoami
pwd
df -h
```

We need to execute each command manually.

With a Bash script:

```bash
#!/bin/bash

date
whoami
pwd
df -h
```

Save these commands inside a file named `system-info.sh`.

Now we can execute all the commands using one script.

```bash
bash system-info.sh
```

## 3. Why Do We Need Bash Scripting?

Bash scripting helps automate repetitive tasks.

Some common uses include:

| Task | Example |
|---|---|
| System Monitoring | Check CPU, RAM and disk usage |
| Backup | Automatically back up important files |
| File Management | Create, move and delete files |
| Service Management | Check whether a service is running |
| Deployment | Automate application deployment steps |
| Log Management | Check and process log files |

### Bash Scripting in DevOps

DevOps engineers use scripts to reduce manual work.

For example, a script can:

1. Check application files.
2. Create a backup.
3. Restart an application service.
4. Check whether the service is running.

This makes repeated server operations easier.

## 4. Creating Your First Bash Script

Let's create a simple Bash script on Ubuntu.

### Step 1: Create a File

Open your terminal and execute:

```bash
nano hello.sh
```

This creates and opens a file named `hello.sh` using the Nano text editor.

### Step 2: Write Your First Script

Add the following content:

```bash
#!/bin/bash

echo "Hello, World!"
echo "Welcome to Bash Scripting"
```

Let's understand each line.

**`#!/bin/bash`**

This is called the **Shebang**.

It tells the system to use Bash to execute the script when it is run directly.

**`echo`**

The `echo` command displays text in the terminal.

### Step 3: Save the File

If you are using Nano:

1. Press `Ctrl + O` to save.
2. Press `Enter` to confirm the filename.
3. Press `Ctrl + X` to exit.

### Step 4: Run the Script

You can execute a Bash script using the `bash` command:

```bash
bash hello.sh
```

Output:

```text
Hello, World!
Welcome to Bash Scripting
```

Congratulations! You have created and executed your first Bash script.

## 5. Understanding the Shebang

The first line of a Bash script is commonly:

```bash
#!/bin/bash
```

This line is called the **Shebang**.

It tells the operating system which interpreter should execute the script when it is run directly.

An interpreter is a program that reads and executes instructions written in a particular scripting language.

For Bash scripts, the interpreter is usually `/bin/bash`.

Another commonly used option is:

```bash
#!/usr/bin/env bash
```

This finds Bash using the system's environment path.

Both forms are used in real-world scripts.

## 6. Making a Script Executable

We can execute a script using the `bash` command.

But we can also give the file execute permission.

### Check File Permissions

```bash
ls -l hello.sh
```

You may see:

```text
-rw-r--r-- 1 vignesh vignesh 75 hello.sh
```

The file does not currently have execute permission.

### Add Execute Permission

```bash
chmod +x hello.sh
```

This adds execute permission to the file.

### Run the Script Directly

```bash
./hello.sh
```

Output:

```text
Hello, World!
Welcome to Bash Scripting
```

The `./` means the script is located in the current directory.

## 7. Using Linux Commands Inside Bash Scripts

One useful feature of Bash scripting is that we can use normal Linux commands inside a script.

Let's create a script that displays basic system information.

### Create a Script

```bash
nano system-info.sh
```

Add the following content:

```bash
#!/bin/bash

echo "===== System Information ====="

echo "Current User:"
whoami

echo "Current Directory:"
pwd

echo "System Date:"
date

echo "Disk Usage:"
df -h

echo "Memory Usage:"
free -h

echo "System Uptime:"
uptime
```

Save the file and execute it:

```bash
bash system-info.sh
```

The script executes each command and displays the results.

This is a simple example of how Bash scripting can combine multiple Linux commands into one automated process.

## 8. Adding Comments in Bash Scripts

Comments are used to explain what a script or command does.

Bash ignores comments during execution.

A comment starts with the `#` symbol.

Example:

```bash
#!/bin/bash

# Display the current username
whoami

# Display disk usage
df -h

# Display memory usage
free -h
```

Comments make scripts easier to understand and maintain.

**Note:** The shebang is also written using `#`, but it has a special purpose when placed at the beginning of an executable script.

## 9. Understanding Script Execution Flow

Bash normally executes commands from top to bottom.

For example:

```bash
#!/bin/bash

echo "Starting the script"

date

echo "Checking disk usage"

df -h

echo "Script completed"
```

### Execution Flow

```mermaid
flowchart TD
    A["Start Script"] --> B["Display Starting Message"]
    B --> C["Execute date"]
    C --> D["Display Disk Usage Message"]
    D --> E["Execute df -h"]
    E --> F["Display Completed Message"]
    F --> G["End Script"]
```

Each command runs in sequence.

We will learn how to control this execution flow using conditions and loops in the next topics.

## 10. Common Mistakes in Bash Scripting

Beginners may face some common problems.

### Mistake 1: Permission Denied

Command:

```bash
./hello.sh
```

Error:

```text
Permission denied
```

Solution:

```bash
chmod +x hello.sh
```

### Mistake 2: File Not Found

Error:

```text
bash: hello.sh: No such file or directory
```

Possible reason:

- The file does not exist in the current directory.
- The filename is incorrect.
- You are executing the command from a different directory.

Check your current directory:

```bash
pwd
```

List files:

```bash
ls
```

### Mistake 3: Incorrect Shebang

If the interpreter path is incorrect, the script may not execute directly.

Check the first line:

```bash
head -n 1 hello.sh
```

For a normal Ubuntu Bash installation, use:

```bash
#!/bin/bash
```

## 11. Where Is Bash Scripting Used in DevOps?

Bash scripting is useful in many DevOps activities.

**Server Monitoring**

Scripts can check disk usage, memory usage and running services.

**Backup Automation**

Scripts can create backups of application files and important directories.

**Application Deployment**

Scripts can automate repeated deployment commands.

**Log Management**

Scripts can search logs and identify specific messages.

**Service Management**

Scripts can check and manage application services.

Bash scripting is especially useful when working with Linux servers because many administrative tasks can be performed directly from the command line.

## Key Takeaways

- Bash is a command-line shell used in Linux.
- Bash scripting combines multiple commands inside a file.
- Bash scripts commonly use the `.sh` extension.
- The shebang identifies the script interpreter.
- `echo` displays messages in the terminal.
- `chmod +x` adds execute permission.
- `bash filename.sh` executes a script using Bash.
- `./filename.sh` runs an executable script from the current directory.
- Bash scripting helps automate repetitive Linux and DevOps tasks.

Bash scripting is an important skill for automating Linux server operations and DevOps workflows.
