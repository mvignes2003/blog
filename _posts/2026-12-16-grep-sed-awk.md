---
layout: post
title: "Text Processing with grep, sed & awk"
date: 2026-12-16 11:15:00 +0000
categories: [DevOps, Linux Administration]
tags: [linux, grep, sed, awk]
mermaid: true
---

When working with Linux, you often need to search, filter, modify, and extract information from text files.

For example, you may want to find errors in application logs, replace a word in a configuration file, or extract specific columns from a file.

Linux provides powerful commands for these tasks.

In this article, we will learn three important commands:

- `grep` – Searches for specific text.
- `sed` – Finds and modifies text.
- `awk` – Extracts and processes structured text.

## 1. What Is Text Processing?

**Text processing** means searching, filtering, modifying, or extracting information from text.

For example, imagine an application log contains hundreds of lines. You only want to see lines containing the word `ERROR`.

Instead of reading the entire file, you can use Linux commands to find the required information.

## 2. grep – Search and Filter Text

The `grep` command searches for specific words or patterns in text files.

A **pattern** is the text or rule you want to search for.

### Search for a Word

```bash
grep "ERROR" application.log
```

Displays all lines containing `ERROR`.

### Ignore Uppercase and Lowercase

```bash
grep -i "error" application.log
```

Finds `error`, `ERROR`, and `Error`.

### Display Matching Line Numbers

```bash
grep -n "ERROR" application.log
```

Displays matching lines with their line numbers.

### Count Matching Lines

```bash
grep -c "ERROR" application.log
```

Displays the number of lines containing `ERROR`.

### Search for Multiple Words

```bash
grep -E "ERROR|WARNING" application.log
```

Displays lines containing either `ERROR` or `WARNING`.

Here, `-E` enables extended pattern matching. The `|` symbol means OR.

### Exclude Matching Lines

```bash
grep -v "INFO" application.log
```

Displays lines that do not contain `INFO`.

### Search Inside Multiple Files

```bash
grep -r "ERROR" /var/log/
```

Searches for `ERROR` inside files in the specified directory and its subdirectories.

## 3. sed – Find and Replace Text

The `sed` command is a text-processing tool used to search, replace, delete, and modify text.

It is especially useful when working with configuration files and text data.

### Replace a Word

```bash
sed 's/old/new/' file.txt
```

Replaces the first occurrence of `old` with `new` in each line and displays the result in the terminal.

Here:

- `s` means substitute (replace).
- `old` is the text to find.
- `new` is the replacement text.

### Replace All Occurrences in Each Line

```bash
sed 's/old/new/g' file.txt
```

The `g` option replaces all occurrences in each line instead of only the first one.

### Replace Text Directly in a File

```bash
sed -i 's/old/new/g' file.txt
```

The `-i` option edits the original file directly.

**Important:** Be careful when using `-i`, because it changes the original file. Keep a backup if the file is important.

You can create a backup automatically with:

```bash
sed -i.bak 's/old/new/g' file.txt
```

This updates `file.txt` and keeps the original content in `file.txt.bak`.

### Delete a Specific Line

```bash
sed '3d' file.txt
```

Deletes the third line from the displayed output. It does not modify the original file.

### Display Specific Lines

```bash
sed -n '2,5p' file.txt
```

Displays only lines 2 through 5.

Here:

- `-n` disables automatic printing.
- `p` prints the selected lines.

## 4. awk – Extract and Process Text

The `awk` command is used to read text line by line and extract information from specific fields (columns).

It is useful when working with structured text such as command output, CSV-like data, and log files.

Consider a file named `employees.txt`:

```text
101 Vignesh Developer 25000
102 Arun Tester 22000
103 Kumar Admin 28000
```

Each line contains four fields:

1. Employee ID
2. Name
3. Role
4. Salary

By default, `awk` separates fields using spaces or tabs.

### Display a Specific Column

```bash
awk '{print $1}' employees.txt
```

Displays the first field (Employee ID).

**Output:**

```text
101
102
103
```

### Display Multiple Columns

```bash
awk '{print $1, $2}' employees.txt
```

Displays the first and second fields.

**Output:**

```text
101 Vignesh
102 Arun
103 Kumar
```

### Display the Last Column

```bash
awk '{print $NF}' employees.txt
```

`$NF` represents the last field in each line.

**Output:**

```text
25000
22000
28000
```

### Display a Specific Line

```bash
awk 'NR==2' employees.txt
```

Displays only the second line.

`NR` represents the current line number being processed.

### Filter Based on a Condition

```bash
awk '$4 > 24000' employees.txt
```

Displays records where the fourth field (Salary) is greater than 24000.

**Output:**

```text
101 Vignesh Developer 25000
103 Kumar Admin 28000
```

## 5. Using grep, sed and awk Together

These commands can be combined to process text in a sequence.

For example, consider an application log file:

```text
INFO Application started
ERROR Database connection failed
INFO User logged in
ERROR Payment failed
WARNING Disk space is low
```

**Find error messages:**

```bash
grep "ERROR" application.log
```

**Extract only the error message text:**

```bash
grep "ERROR" application.log | awk '{$1=""; print $0}'
```

The `|` symbol is called a pipe. It sends the output of one command as input to another command.

**Replace a word in the displayed output:**

```bash
sed 's/ERROR/CRITICAL/g' application.log
```

This displays the log with `ERROR` replaced by `CRITICAL`, without changing the original file.

We will learn pipes and command chaining in detail in a later topic.

## 6. grep vs sed vs awk

| Command | Main Purpose | Common Usage |
|---|---|---|
| `grep` | Search and filter text. | Find errors in logs. |
| `sed` | Modify and replace text. | Replace configuration values. |
| `awk` | Extract and process fields. | Extract columns from files. |

## 7. Why Are These Commands Important for DevOps?

These commands are useful when managing applications and Linux servers.

For example:

- `grep` helps find errors in application logs.
- `sed` helps update text in configuration files.
- `awk` helps extract useful information from logs and command output.

They can also be combined to automate repetitive text-processing tasks.

## 8. Key Takeaways

- `grep` searches for specific text and filters matching lines.
- `sed` searches, replaces, and modifies text.
- `awk` extracts and processes information from fields.
- Pipes allow you to combine commands.
- These commands are useful for log analysis and Linux server administration.
