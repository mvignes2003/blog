---
layout: post
title: "Pipes, Redirection & Command Chaining"
date: 2026-12-16 11:25:00 +0000
categories: [DevOps, Linux Administration]
tags: [linux, pipes, redirection]
mermaid: true
---

When working with Linux, you often need to combine commands, save command output into files, or send the output of one command to another.

Linux provides special symbols and operators to perform these tasks.

In this article, we will learn three important concepts:

- **Pipes** – Send the output of one command to another.
- **Redirection** – Send command output or errors to files.
- **Command Chaining** – Run multiple commands together.

## 1. Understanding Command Output

When you run a Linux command, it may produce output on the terminal.

For example:

```bash
ls
```

This displays the files and directories in your current location.

Linux commonly uses three standard data streams:

| Stream | Name | Purpose |
|---|---|---|
| `stdin` | Standard Input | Receives input for a command. |
| `stdout` | Standard Output | Displays normal command output. |
| `stderr` | Standard Error | Displays error messages. |

These streams help Linux manage input, normal output, and errors separately.

## 2. Redirection – Send Output to a File

**Redirection** means changing where a command sends its output or receives its input.

Instead of displaying output on the terminal, you can save it into a file.

### 2.1 `>` – Overwrite File Content

The `>` operator sends command output into a file.

```bash
ls > files.txt
```

This saves the output of `ls` into `files.txt`.

**Important:** If the file already contains data, `>` replaces its existing contents.

### 2.2 `>>` – Append to a File

The `>>` operator adds new output to the end of an existing file.

```bash
date >> files.txt
```

This adds the current date and time to the end of `files.txt` without removing its existing content.

### Difference Between `>` and `>>`

| Operator | Purpose |
|---|---|
| `>` | Replaces existing file content. |
| `>>` | Adds content to the end of a file. |

### 2.3 `<` – Take Input from a File

The `<` operator sends the contents of a file as input to a command.

```bash
wc -l < files.txt
```

This counts the number of lines in `files.txt`.

Here, `wc` is a command used to count lines, words, and characters.

The `-l` option counts lines.

### 2.4 `2>` – Redirect Error Messages

Linux uses `stderr` to display error messages.

The `2>` operator sends error messages into a file.

```bash
ls /invalid-folder 2> errors.txt
```

If the directory does not exist, its error message is saved in `errors.txt` instead of being displayed on the terminal.

### 2.5 `2>>` – Append Error Messages

```bash
ls /invalid-folder 2>> errors.txt
```

This adds new error messages to the end of `errors.txt` without replacing previous errors.

### 2.6 `&>` – Redirect Output and Errors Together

```bash
ls /home /invalid-folder &> result.txt
```

This saves both normal output and error messages into `result.txt`.

**Note:** `&>` is supported by Bash. Other shells may use different syntax.

## 3. Pipes (`|`) – Connect Commands

A **pipe** sends the output of one command as the input of another command.

This allows you to combine multiple commands without creating temporary files.

### Example 1: Connect ls and grep

```bash
ls | grep ".txt"
```

This performs two operations:

1. `ls` lists files and directories.
2. `grep` filters the output and displays matching lines containing `.txt`.

### Example 2: Count Files

```bash
ls | wc -l
```

This counts the number of lines produced by `ls`.

### Example 3: Search for Errors in Logs

```bash
cat application.log | grep "ERROR"
```

This displays lines containing `ERROR` from the application log.

You can also write this more simply:

```bash
grep "ERROR" application.log
```

Using `cat` is unnecessary in this particular example, but it helps demonstrate how a pipe connects commands.

### How a Pipe Works

```mermaid
flowchart LR
    A["First Command"] -->|"Output"| B["Pipe (|)"]
    B -->|"Input"| C["Second Command"]
    C --> D["Final Output"]
```

## 4. Command Chaining – Run Multiple Commands

**Command chaining** means running multiple commands in a single terminal line.

Linux provides different operators to control how commands run.

### 4.1 `;` – Run Commands Sequentially

The semicolon runs commands one after another, regardless of whether the previous command succeeds or fails.

```bash
pwd; ls; date
```

This runs:

1. `pwd` – Displays the current directory.
2. `ls` – Lists files and directories.
3. `date` – Displays the current date and time.

### 4.2 `&&` – Run the Next Command Only on Success

The `&&` operator runs the next command only if the previous command succeeds.

```bash
mkdir Projects && cd Projects
```

Here:

1. Creates the `Projects` directory.
2. Enters `Projects` only if the directory creation succeeds.

### 4.3 `||` – Run the Next Command Only on Failure

The `||` operator runs the next command only if the previous command fails.

```bash
cd Projects || echo "Directory not found"
```

If the `cd Projects` command fails, the message `Directory not found` is displayed.

### Difference Between Command Chaining Operators

| Operator | Behaviour |
|---|---|
| `;` | Runs the next command regardless of success or failure. |
| `&&` | Runs the next command only if the previous command succeeds. |
| `||` | Runs the next command only if the previous command fails. |

## 5. Combining Pipes and Redirection

You can combine pipes and redirection to perform multiple operations.

For example:

```bash
grep "ERROR" application.log > errors.txt
```

This searches for `ERROR` in `application.log` and saves the matching lines into `errors.txt`.

Another example:

```bash
grep "ERROR" application.log | wc -l
```

This counts the number of lines containing `ERROR`.

You can also append the results to an existing file:

```bash
grep "ERROR" application.log >> errors.txt
```

This adds matching lines to the end of `errors.txt`.

## 6. Common Operators at a Glance

| Symbol | Name | Purpose |
|---|---|---|
| `>` | Output Redirection | Saves output and overwrites existing content. |
| `>>` | Append Redirection | Adds output to the end of a file. |
| `<` | Input Redirection | Takes input from a file. |
| `2>` | Error Redirection | Saves error messages. |
| `2>>` | Append Error Redirection | Adds error messages to a file. |
| `&>` | Output and Error Redirection | Saves normal output and errors together in Bash. |
| `|` | Pipe | Connects the output of one command to another. |
| `;` | Sequential Operator | Runs commands one after another. |
| `&&` | AND Operator | Runs the next command if the previous one succeeds. |
| `||` | OR Operator | Runs the next command if the previous one fails. |

## 7. Why Are These Concepts Important for DevOps?

Pipes, redirection, and command chaining are widely used in Linux server administration and automation.

For example:

- Save command output into log files.
- Capture error messages for troubleshooting.
- Search application logs using multiple commands.
- Run commands conditionally.
- Combine commands to perform repetitive tasks.
- Build shell scripts for automation.

These concepts are especially useful when writing Bash scripts and managing application deployments.

## 8. Key Takeaways

- Redirection sends command input or output to different locations.
- `>` overwrites a file, while `>>` appends content.
- `2>` redirects error messages.
- Pipes (`|`) connect commands.
- `;` runs commands sequentially.
- `&&` runs the next command after success.
- `||` runs the next command after failure.

Understanding these concepts helps you combine Linux commands and perform tasks more efficiently.
