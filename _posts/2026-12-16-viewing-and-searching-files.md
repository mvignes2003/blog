---
layout: post
title: "Viewing and Searching Files"
date: 2026-12-16 11:10:00 +0000
categories: [DevOps, Linux Administration]
tags: [linux, commands, search]
mermaid: true
---

When working with Linux, you often need to read files, check their contents, and search for specific information.

For example, you may need to read a configuration file, check application logs, or find an error message.

Linux provides several commands to perform these tasks directly from the terminal.

Let's learn the essential commands with simple examples.

## 1. cat – Display File Contents

The `cat` command displays the contents of a file in the terminal.

**Command:**

```bash
cat notes.txt
```

This displays all the contents of `notes.txt`.

### Display Multiple Files

```bash
cat file1.txt file2.txt
```

This displays the contents of both files one after another.

### Combine Files into Another File

```bash
cat file1.txt file2.txt > combined.txt
```

This combines the contents of both files and saves the result in `combined.txt`.

Here, `>` is called output redirection. It sends command output into a file instead of displaying it in the terminal. We will learn more about this in the Pipes and Redirection topic.

## 2. less – View Large Files

The `less` command allows you to read large files one screen at a time.

**Command:**

```bash
less application.log
```

This opens the file in a view where you can move through its contents.

Useful keyboard controls:

| Key | Purpose |
|---|---|
| `Space` | Moves one screen forward. |
| `b` | Moves one screen backward. |
| `↑` | Moves one line up. |
| `↓` | Moves one line down. |
| `/word` | Searches for a word. |
| `q` | Exits the viewer. |

The `less` command is especially useful when reading large Linux log files.

## 3. head – View the Beginning of a File

The `head` command displays the first 10 lines of a file by default.

**Command:**

```bash
head application.log
```

### Display a Specific Number of Lines

```bash
head -n 5 application.log
```

This displays only the first 5 lines.

You can change `5` to any number of lines you want to view.

## 4. tail – View the End of a File

The `tail` command displays the last 10 lines of a file by default.

**Command:**

```bash
tail application.log
```

### Display a Specific Number of Lines

```bash
tail -n 5 application.log
```

This displays the last 5 lines.

### Follow a File in Real Time

```bash
tail -f application.log
```

The `-f` option keeps the command running and displays new lines as they are added to the file.

This is useful when monitoring application logs or checking server errors while an application is running.

Press `Ctrl + C` to stop following the file.

## 5. grep – Search for Specific Text

The `grep` command searches for a specific word or pattern inside a file.

**Command:**

```bash
grep "error" application.log
```

This displays lines containing the word `error`.

### Case-Insensitive Search

```bash
grep -i "error" application.log
```

The `-i` option ignores uppercase and lowercase differences.

For example, it can match `error`, `ERROR`, and `Error`.

### Display Line Numbers

```bash
grep -n "error" application.log
```

The `-n` option displays matching lines along with their line numbers.

### Search in Multiple Files

```bash
grep "error" app.log system.log
```

This searches for `error` in both files.

### Search Recursively in Directories

```bash
grep -r "error" /var/log/
```

The `-r` option searches inside files in the specified directory and its subdirectories.

Some system log files may require `sudo` permissions to read.

## 6. find – Search for Files and Directories

The `find` command searches for files and directories based on their names, locations, and other conditions.

### Find a File by Name

```bash
find /home/vignesh -name "notes.txt"
```

This searches for a file named `notes.txt` inside `/home/vignesh` and its subdirectories.

### Find All .log Files

```bash
find /var/log -name "*.log"
```

This searches for files ending with `.log` inside `/var/log` and its subdirectories.

### Case-Insensitive File Search

```bash
find /home/vignesh -iname "notes.txt"
```

The `-iname` option ignores uppercase and lowercase differences in the filename.

### Find Directories Only

```bash
find /home/vignesh -type d
```

This displays directories inside the specified location and its subdirectories.

### Find Files Only

```bash
find /home/vignesh -type f
```

This displays files inside the specified location and its subdirectories.

**Note:** Searching system directories may require additional permissions. You can use `sudo` when necessary and when you have permission.

## 7. Difference Between Common Viewing and Searching Commands

| Command | Purpose |
|---|---|
| `cat` | Displays file contents. |
| `less` | Views large files page by page. |
| `head` | Displays the beginning of a file. |
| `tail` | Displays the end of a file. |
| `grep` | Searches for text inside files. |
| `find` | Searches for files and directories. |

## 8. Why Are These Commands Important for DevOps?

These commands are frequently used when managing Linux servers and applications.

For example:

- Use `cat` to read configuration files.
- Use `less` to inspect large log files.
- Use `head` and `tail` to check specific parts of a file.
- Use `tail -f` to monitor application logs in real time.
- Use `grep` to find errors in log files.
- Use `find` to locate files and directories.

## 9. Key Takeaways

- `cat` displays file contents.
- `less` helps read large files.
- `head` displays the beginning of a file.
- `tail` displays the end of a file.
- `grep` searches for specific text inside files.
- `find` locates files and directories.

These commands are essential when reading configuration files, searching application errors, and troubleshooting Linux servers.
