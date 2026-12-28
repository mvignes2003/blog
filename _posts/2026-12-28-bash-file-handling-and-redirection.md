---
layout: post
title: "File Handling, Pipes & Redirection"
date: 2026-12-28 11:15:00 +0000
categories: [DevOps, Bash & Python Scripting]
tags: [bash, scripting, pipes, redirection]
mermaid: true
---

## 1. Introduction to File Handling in Bash

**File handling** means reading, creating, writing, modifying, and managing files using a script.

In DevOps, scripts often work with files such as:

- Application log files
- Configuration files
- Backup files
- Deployment files
- Monitoring reports

For example, a Bash script can read an application log, find error messages, and save them into another file.

Bash provides commands and redirection operators to perform these operations.

## 2. Reading Files in Bash

We can use commands such as `cat`, `head`, and `tail` to read file contents.

Consider a file named `servers.txt`:

```text
web01
web02
db01
app01
```

### Using cat

The `cat` command displays the complete contents of a file.

```bash
cat servers.txt
```

Output:

```text
web01
web02
db01
app01
```

### Using head

The `head` command displays the first lines of a file.

```bash
head -n 2 servers.txt
```

Output:

```text
web01
web02
```

### Using tail

The `tail` command displays the last lines of a file.

```bash
tail -n 2 servers.txt
```

Output:

```text
db01
app01
```

These commands are useful when working with configuration files and application logs.

## 3. Reading Files Line by Line

Sometimes we need to process every line in a file separately.

We can use a `while` loop with `read` to achieve this.

Example:

```bash
#!/bin/bash

while IFS= read -r line
do
    echo "Server: $line"
done < servers.txt
```

Output:

```text
Server: web01
Server: web02
Server: db01
Server: app01
```

### Understanding the Script

- `while` repeats the operation for each line.
- `IFS=` prevents leading and trailing whitespace from being removed by `read`.
- `read -r` reads a line without treating backslashes as escape characters.
- `$line` contains the current line.
- `< servers.txt` provides the file as input to the loop.

**Important:** `IFS= read -r` is a useful standard pattern when reading text files line by line.

## 4. Writing Data into Files

We can write information into a file using commands such as `echo` and `printf`.

### Using echo

```bash
echo "Application started" > application.log
```

This creates the file if it does not exist and writes the message into it.

If the file already contains data, the `>` operator replaces its existing contents.

### Using printf

The `printf` command provides more control over formatting.

```bash
printf "Server: %s\nStatus: %s\n" "web01" "Running" > server_status.txt
```

Output when viewing the file:

```text
Server: web01
Status: Running
```

Here:

- `%s` represents a string value.
- `\n` adds a new line.
- `>` redirects the output into the file.

## 5. Appending Data to Files

Sometimes we need to add new information without deleting existing content.

Use `>>` to append data to a file.

Example:

```bash
echo "Application started" > application.log
echo "Database connected" >> application.log
echo "Application is running" >> application.log
```

View the file:

```bash
cat application.log
```

Output:

```text
Application started
Database connected
Application is running
```

### Difference Between `>` and `>>`

| Operator | Purpose |
|---|---|
| `>` | Creates or overwrites a file. |
| `>>` | Creates a file if needed or appends to it. |

This distinction is important when writing log files because using `>` repeatedly can remove previously recorded information.

## 6. Checking File Properties

Bash provides file test operators to check whether a file exists and whether it has particular properties.

Example:

```bash
#!/bin/bash

file="application.log"

if [ -f "$file" ]; then
    echo "File exists"

    if [ -r "$file" ]; then
        echo "File is readable"
    fi

    if [ -w "$file" ]; then
        echo "File is writable"
    fi
else
    echo "File does not exist"
fi
```

Possible output:

```text
File exists
File is readable
File is writable
```

The output depends on the file and current user's permissions.

Other useful file checks:

| Operator | Purpose |
|---|---|
| `-e` | Checks whether a path exists. |
| `-f` | Checks whether it is a regular file. |
| `-d` | Checks whether it is a directory. |
| `-s` | Checks whether a file exists and is not empty. |
| `-r` | Checks read permission. |
| `-w` | Checks write permission. |
| `-x` | Checks execute permission. |

## 7. Creating and Managing Files from Scripts

Bash scripts can create directories, create files, copy files, and move files.

### Creating a Directory

```bash
mkdir -p /tmp/devops/logs
```

The `-p` option creates missing parent directories and does not report an error if the directory already exists.

### Creating an Empty File

```bash
touch /tmp/devops/logs/application.log
```

This creates an empty file if it does not exist. If it already exists, its modification timestamp is updated.

### Copying Files

```bash
cp application.log application_backup.log
```

This creates a copy of the file.

### Moving or Renaming Files

```bash
mv application_backup.log old_application.log
```

This moves or renames the file.

### Removing Files

```bash
rm old_application.log
```

This removes the file.

**Important:** Commands such as `rm` can permanently delete data. Always validate file paths before using them in automation scripts.

## 8. Standard Input, Output & Error

When a command runs in Linux, it normally uses three standard data streams.

These streams are identified by file descriptor numbers.

| Stream | File Descriptor | Purpose |
|---|---:|---|
| stdin | 0 | Receives input. |
| stdout | 1 | Displays normal output. |
| stderr | 2 | Displays error messages. |

### Standard Input (stdin)

Standard input provides data to a command.

For example:

```bash
read -p "Enter your name: " name
```

The user enters information through standard input.

### Standard Output (stdout)

Standard output contains the normal result of a command.

Example:

```bash
echo "Application started"
```

Output:

```text
Application started
```

### Standard Error (stderr)

Standard error contains error messages.

Example:

```bash
cat missing.txt
```

Possible output:

```text
cat: missing.txt: No such file or directory
```

The error is written to stderr.

Understanding these three streams helps us control command output in automation scripts.

## 9. Output Redirection

**Redirection** means changing where a command receives input or sends its output.

By default, normal command output appears in the terminal.

We can redirect it into a file.

### Redirect stdout Using `>`

```bash
echo "Deployment started" > deployment.log
```

The message is saved in `deployment.log` instead of being displayed in the terminal.

### Append stdout Using `>>`

```bash
echo "Deployment completed" >> deployment.log
```

The new message is added to the existing file.

### Redirect stderr Using `2>`

```bash
cat missing.txt 2> error.log
```

The error message is saved in `error.log`.

### Append stderr Using `2>>`

```bash
cat another_missing.txt 2>> error.log
```

This appends the new error message to the same file.

### Redirect stdout and stderr Together

We can redirect both normal output and error output into one file.

```bash
ls /home /missing-directory > command.log 2>&1
```

Here:

- `>` redirects stdout to `command.log`.
- `2>&1` redirects stderr to the same destination as stdout.

The order matters because redirections are processed from left to right.

Another Bash option is:

```bash
ls /home /missing-directory &> command.log
```

This redirects both stdout and stderr into the same file.

## 10. Input Redirection

Input redirection allows a command to read information from a file instead of receiving it directly from the keyboard.

Use `<` for input redirection.

Example:

```bash
sort < servers.txt
```

This reads the contents of `servers.txt` and sorts the lines.

Output:

```text
app01
db01
web01
web02
```

Here, the file provides input to the `sort` command.

### Using Input Redirection with a Script

```bash
#!/bin/bash

while IFS= read -r line
do
    echo "Processing: $line"
done < servers.txt
```

The script processes the file without requiring manual input.

## 11. Using Pipes (`|`)

A **pipe** sends the standard output of one command directly to the standard input of another command.

Instead of saving intermediate output into a file, we can connect commands together.

Syntax:

```bash
command1 | command2
```

### Example: Sorting Server Names

```bash
cat servers.txt | sort
```

Output:

```text
app01
db01
web01
web02
```

Here:

- `cat` reads the file.
- `|` passes its output to `sort`.
- `sort` arranges the lines alphabetically.

For this particular task, we can also use the simpler command:

```bash
sort servers.txt
```

### Example: Counting Log Entries

Consider `application.log`:

```text
Application started
Database connected
Error: Connection failed
Application restarted
Error: Timeout occurred
```

Count the number of lines containing `Error`:

```bash
grep "Error" application.log | wc -l
```

Output:

```text
2
```

Here:

- `grep` selects lines containing `Error`.
- `|` passes matching lines to the next command.
- `wc -l` counts the lines.

### Connecting Multiple Commands

We can connect more than two commands using pipes.

```bash
cat application.log | grep "Error" | sort
```

The flow is:

1. Read the log file.
2. Find lines containing `Error`.
3. Sort the matching lines.

For a simple file search, we can avoid the unnecessary `cat` command:

```bash
grep "Error" application.log | sort
```

## 12. Combining Pipes and Redirection

Pipes and redirection can be combined to process information and save the result.

Example:

```bash
grep "Error" application.log | sort > error_report.txt
```

This command:

1. Searches for lines containing `Error`.
2. Sorts the matching lines.
3. Saves the result in `error_report.txt`.

### Saving Output and Errors Separately

```bash
ls /home /missing-directory > output.log 2> error.log
```

This creates two files:

- `output.log` contains normal output.
- `error.log` contains error messages.

This is useful when debugging scripts and checking command failures.

### Understanding the Data Flow

```mermaid
flowchart LR
    A["Input File"] --> B["grep"]
    B --> C["sort"]
    C --> D["Redirection"]
    D --> E["Output File"]
```

The pipe transfers data between commands, and redirection saves the final output into a file.

## 13. Practical Example: Log File Processing and Report Generation

Let's create a Bash script that reads an application log file, finds error messages, and generates a report.

### Step 1: Create a Sample Log File

Create a file named `application.log`.

```text
Application started
Database connected
User logged in
Error: Database connection failed
Application restarted
Error: Request timeout
User logged out
Error: Service unavailable
```

### Step 2: Create the Script

Create a file named `log_report.sh`.

```bash
#!/bin/bash

log_file="application.log"
report_file="error_report.txt"

if [ ! -f "$log_file" ]; then
    echo "Error: Log file not found."
    exit 1
fi

echo "Application Error Report" > "$report_file"
echo "-------------------------" >> "$report_file"

grep -i "error" "$log_file" >> "$report_file"

error_count=$(grep -ic "error" "$log_file")

echo "" >> "$report_file"
echo "Total Errors: $error_count" >> "$report_file"

echo "Report generated successfully."
echo "Report location: $report_file"
```

### Step 3: Execute the Script

```bash
bash log_report.sh
```

Output:

```text
Report generated successfully.
Report location: error_report.txt
```

### Step 4: View the Generated Report

```bash
cat error_report.txt
```

Output:

```text
Application Error Report
-------------------------
Error: Database connection failed
Error: Request timeout
Error: Service unavailable

Total Errors: 3
```

### Understanding the Script

| Command | Purpose |
|---|---|
| `-f` | Checks whether the log file exists as a regular file. |
| `>` | Creates or overwrites the report file. |
| `>>` | Appends information to the report. |
| `grep -i` | Searches without case sensitivity. |
| `grep -c` | Counts matching lines. |
| `$(...)` | Captures command output into a variable. |
| `cat` | Displays the generated report. |

This is a simple example of automating log analysis using Bash.

**Note:** This example counts matching lines. If a line contains the word `error` multiple times, it is still counted as one matching line.

## 14. Best Practices for File Handling and Redirection

When writing Bash automation scripts, follow these practices:

1. Always check whether required files exist before reading them.
2. Use quotes around file paths and variable expansions.
3. Use `>>` when you want to preserve existing log information.
4. Use separate files for normal output and error messages when debugging.
5. Avoid unnecessary commands in a pipeline.
6. Validate file paths before deleting or overwriting files.
7. Use meaningful names for generated reports and log files.
8. Check command exit statuses when an operation must succeed before continuing.

## Key Takeaways

- File handling allows Bash scripts to read, write, and manage files.
- `while IFS= read -r` is useful for reading files line by line.
- `>` overwrites a file, while `>>` appends data.
- stdin, stdout, and stderr represent standard input, output, and error streams.
- `<` redirects input from a file.
- `2>` redirects error output.
- `|` connects the output of one command to the input of another.
- Pipes and redirection help automate log processing and report generation.
