---
layout: post
title: "Functions and Command-Line Arguments"
date: 2026-12-28 11:10:00 +0000
categories: [DevOps, Bash & Python Scripting]
tags: [bash, scripting, functions, arguments]
mermaid: true
---

## 1. What Are Functions in Bash?

A **function** is a reusable block of commands that performs a specific task.

Instead of writing the same commands multiple times, we can place them inside a function and call that function whenever needed.

For example, in a server automation script, we may need to:

- Check server status.
- Display disk usage.
- Create backups.
- Restart services.

We can create separate functions for each task.

### Why Use Functions?

- Avoid repeating the same code.
- Make scripts easier to read.
- Divide large scripts into smaller parts.
- Make troubleshooting easier.
- Reuse commands whenever needed.

## 2. Creating and Calling Functions

In Bash, we can define a function using the following syntax:

```bash
function_name() {
    # Commands
}
```

Example:

```bash
#!/bin/bash

welcome() {
    echo "Welcome to Bash scripting!"
}

welcome
```

Output:

```text
Welcome to Bash scripting!
```

Here:

- `welcome()` defines the function.
- Commands inside `{ }` belong to the function.
- `welcome` calls and executes the function.

**Important:** Defining a function does not execute it. We must call it separately.

### Calling a Function Multiple Times

Once a function is defined, we can call it multiple times.

```bash
#!/bin/bash

show_message() {
    echo "Learning Bash Functions"
}

show_message
show_message
show_message
```

Output:

```text
Learning Bash Functions
Learning Bash Functions
Learning Bash Functions
```

## 3. Passing Arguments to Functions

Functions can accept values called **arguments**.

Arguments allow us to pass different information whenever we call a function.

Example:

```bash
#!/bin/bash

greet() {
    echo "Hello, $1!"
}

greet "Vignesh"
greet "Arun"
```

Output:

```text
Hello, Vignesh!
Hello, Arun!
```

Here:

- `$1` represents the first argument passed to the function.
- `"Vignesh"` is passed during the first call.
- `"Arun"` is passed during the second call.

### Passing Multiple Arguments

We can pass multiple values to a function.

```bash
#!/bin/bash

show_details() {
    echo "Name: $1"
    echo "Role: $2"
    echo "Location: $3"
}

show_details "Vignesh" "Developer" "Tamil Nadu"
```

Output:

```text
Name: Vignesh
Role: Developer
Location: Tamil Nadu
```

Each argument is accessed using its position.

## 4. Function Parameters

Bash provides special variables to access function arguments.

| Variable | Meaning |
|---|---|
| `$1` | First argument |
| `$2` | Second argument |
| `$3` | Third argument |
| `$#` | Number of arguments |
| `$@` | All arguments as separate words when quoted |
| `$*` | All arguments together as a single word when quoted |

Example:

```bash
#!/bin/bash

server_info() {
    echo "First server: $1"
    echo "Second server: $2"
    echo "Total servers: $#"
}

server_info "web01" "web02"
```

Output:

```text
First server: web01
Second server: web02
Total servers: 2
```

### Understanding $@ and $*

Consider this function:

```bash
#!/bin/bash

show_servers() {
    echo "Using @:"
    printf '<%s>\n' "$@"

    echo "Using *:"
    printf '<%s>\n' "$*"
}

show_servers "web01" "web server 02" "db01"
```

Output:

```text
Using @:
<web01>
<web server 02>
<db01>
Using *:
<web01 web server 02 db01>
```

The difference:

- `"$@"` preserves each argument as a separate item.
- `"$*"` combines all arguments into one string.

For most cases where we need to process arguments individually, prefer `"$@"`.

## 5. Returning Values from Functions

Bash functions can return an **exit status** using the `return` command.

The exit status tells us whether a function completed successfully or encountered a problem.

- `return 0` means success.
- A non-zero value indicates failure or another status.

Example:

```bash
#!/bin/bash

check_number() {
    if [ "$1" -gt 0 ]; then
        return 0
    else
        return 1
    fi
}

check_number 10

if [ "$?" -eq 0 ]; then
    echo "Positive number"
else
    echo "Not a positive number"
fi
```

Output:

```text
Positive number
```

Here, `$?` contains the exit status of the most recently executed command.

**Important:** Bash's `return` is used for status codes, not for returning arbitrary strings or large values.

### Returning Text Using Command Substitution

If we need a function to produce text, we can capture its output using command substitution.

```bash
#!/bin/bash

get_server_name() {
    echo "web01"
}

server=$(get_server_name)

echo "Server: $server"
```

Output:

```text
Server: web01
```

Here, `$(...)` executes the function and captures its standard output.

## 6. Local Variables Inside Functions

By default, variables created inside a Bash function are not automatically limited to that function.

Use the `local` keyword to create a variable that belongs to the function.

Example:

```bash
#!/bin/bash

show_details() {
    local server="web01"

    echo "Inside function: $server"
}

show_details

echo "Outside function: ${server:-Not available}"
```

Output:

```text
Inside function: web01
Outside function: Not available
```

Here:

- `local` creates a function-local variable.
- The variable can be accessed inside the function.
- It is not available as a normal variable outside the function.

### Why Use Local Variables?

Consider a script with multiple functions. If every function uses the same variable names, values may accidentally overwrite each other.

Using `local` helps prevent unwanted changes to variables outside the function.

## 7. Understanding Command-Line Arguments

**Command-line arguments** are values passed to a script when executing it from the terminal.

They allow us to provide input without editing the script.

For example:

```bash
./deploy.sh production
```

Here:

- `deploy.sh` is the script.
- `production` is the argument passed to the script.

Inside the script, we can access this value using positional parameters.

Command-line arguments are useful for:

- Selecting deployment environments.
- Providing file paths.
- Passing server names.
- Specifying backup locations.
- Controlling automation tasks.

## 8. Positional Parameters

Bash provides special variables to access command-line arguments.

| Variable | Meaning |
|---|---|
| `$0` | Script name or invocation path |
| `$1` | First argument |
| `$2` | Second argument |
| `$3` | Third argument |
| `$#` | Number of arguments |
| `$@` | All positional arguments |
| `$*` | All positional arguments as a combined value |

### Example: Accessing Script Arguments

Create a file named `info.sh`.

```bash
#!/bin/bash

echo "Script name: $0"
echo "First argument: $1"
echo "Second argument: $2"
echo "Total arguments: $#"
```

Execute the script:

```bash
bash info.sh Vignesh Developer
```

Output:

```text
Script name: info.sh
First argument: Vignesh
Second argument: Developer
Total arguments: 2
```

The values are automatically assigned based on their position.

### Accessing All Arguments

Use `"$@"` to process all arguments separately.

```bash
#!/bin/bash

for argument in "$@"
do
    echo "Argument: $argument"
done
```

Execute:

```bash
bash info.sh web01 web02 db01
```

Output:

```text
Argument: web01
Argument: web02
Argument: db01
```

This is useful when a script needs to process an unknown number of inputs.

## 9. Using Shift to Process Arguments

The `shift` command removes the first positional argument and moves the remaining arguments one position to the left.

For example:

Before `shift`:

```text
$1 = web01
$2 = web02
$3 = db01
```

After `shift`:

```text
$1 = web02
$2 = db01
```

Example:

```bash
#!/bin/bash

echo "First: $1"

shift

echo "After shift: $1"
echo "Remaining arguments: $#"
```

Execute:

```bash
bash info.sh web01 web02 db01
```

Output:

```text
First: web01
After shift: web02
Remaining arguments: 2
```

### Processing Multiple Arguments with Shift

```bash
#!/bin/bash

while [ "$#" -gt 0 ]
do
    echo "Processing: $1"
    shift
done
```

Execute:

```bash
bash info.sh web01 web02 db01
```

Output:

```text
Processing: web01
Processing: web02
Processing: db01
```

This approach is useful when building scripts that process command-line options one by one.

## 10. Handling Multiple Command-Line Arguments

Sometimes a script requires multiple arguments to perform a task.

We should validate the number of arguments before using them.

Example:

```bash
#!/bin/bash

if [ "$#" -ne 2 ]; then
    echo "Usage: $0 <source> <destination>"
    exit 1
fi

source_dir="$1"
destination_dir="$2"

echo "Source: $source_dir"
echo "Destination: $destination_dir"
```

Execute:

```bash
bash backup.sh /home/user/data /backup/data
```

Output:

```text
Source: /home/user/data
Destination: /backup/data
```

If we provide the wrong number of arguments:

```bash
bash backup.sh /home/user/data
```

Output:

```text
Usage: backup.sh <source> <destination>
```

Here:

- `$#` checks the number of arguments.
- `-ne` means not equal.
- `exit 1` stops the script with a failure status.
- `$1` and `$2` store the supplied paths.

Argument validation helps prevent scripts from running with missing information.

## 11. Default Values for Arguments

Sometimes users may not provide all the arguments required by a script.

We can assign default values using Bash parameter expansion.

Example:

```bash
#!/bin/bash

environment="${1:-development}"

echo "Environment: $environment"
```

Run without an argument:

```bash
bash deploy.sh
```

Output:

```text
Environment: development
```

Run with an argument:

```bash
bash deploy.sh production
```

Output:

```text
Environment: production
```

Here:

- `${1:-development}` uses the first argument if it is set and non-empty.
- Otherwise, it uses `development`.

This is useful for deployment scripts where we want a default environment.

## 12. Practical Example: Server Backup Script Using Functions and Arguments

Let's combine functions and command-line arguments to create a simple backup script.

The script will:

1. Accept a source directory.
2. Accept a backup destination.
3. Validate the supplied arguments.
4. Check whether the source directory exists.
5. Create the backup directory if needed.
6. Create a compressed backup archive.

### Backup Script

Create a file named `backup.sh`.

```bash
#!/bin/bash

show_usage() {
    echo "Usage: $0 <source_directory> <backup_directory>"
}

create_backup() {
    local source_dir="$1"
    local backup_dir="$2"

    if [ ! -d "$source_dir" ]; then
        echo "Error: Source directory does not exist."
        return 1
    fi

    if [ ! -d "$backup_dir" ]; then
        mkdir -p "$backup_dir" || {
            echo "Error: Could not create backup directory."
            return 1
        }
    fi

    local backup_file
    backup_file="$backup_dir/backup_$(date +%Y%m%d_%H%M%S).tar.gz"

    if tar -czf "$backup_file" -C "$source_dir" .; then
        echo "Backup created successfully."
        echo "Location: $backup_file"
    else
        echo "Error: Backup failed."
        return 1
    fi
}

if [ "$#" -ne 2 ]; then
    show_usage
    exit 1
fi

create_backup "$1" "$2"
exit $?
```

### Execute the Script

```bash
bash backup.sh /home/user/project /home/user/backups
```

Example output:

```text
Backup created successfully.
Location: /home/user/backups/backup_20261228_203000.tar.gz
```

The timestamp and backup filename will depend on when the script runs.

### Understanding the Script

| Part | Purpose |
|---|---|
| `show_usage()` | Displays the correct command format. |
| `create_backup()` | Contains the backup operations. |
| `$#` | Checks the number of supplied arguments. |
| `$1` | Source directory. |
| `$2` | Backup destination. |
| `local` | Keeps variables limited to the function. |
| `mkdir -p` | Creates the destination directory if needed. |
| `date` | Generates a timestamp for the filename. |
| `tar -czf` | Creates a compressed archive. |
| `return 1` | Reports a failure from the function. |
| `exit $?` | Exits the script using the function's status. |

**Important:** This is a basic local backup example. For production backups, also consider permissions, available disk space, backup retention, separate storage, and testing the restoration process.

## Key Takeaways

- Functions group commands into reusable blocks.
- Functions can receive arguments using positional parameters.
- `$1`, `$2`, and `$3` access individual arguments.
- `$#` gives the number of arguments.
- `"$@"` preserves arguments as separate values.
- `shift` moves positional arguments to the left.
- `return` provides a function exit status.
- `local` creates variables limited to a function.
- Command-line arguments make scripts flexible.
- Combining functions and arguments helps build reusable automation scripts.
