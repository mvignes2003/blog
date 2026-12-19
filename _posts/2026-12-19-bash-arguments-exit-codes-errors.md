---
layout: post
title: "Arguments, Exit Codes & Error Handling"
date: 2026-12-19 13:10:00 +0000
categories: [DevOps, Linux Administration]
tags: [linux, bash, scripting]
mermaid: true
---

In the previous topic, we learned about variables, conditions, loops, and functions in Bash scripting.

But real-world scripts need to handle more situations.

For example:

- Passing information when running a script.
- Checking whether a command completed successfully.
- Identifying errors.
- Stopping a script when something goes wrong.
- Displaying useful error messages.

Bash provides arguments, exit codes, and error-handling techniques to manage these situations.

Let's understand them step by step.

## 1. What Are Script Arguments?

Arguments are values passed to a script when executing it.

Instead of writing values directly inside a script, we can provide them when running the script.

For example:

```bash
bash welcome.sh Vignesh
```

Here:

- `welcome.sh` is the script name.
- `Vignesh` is an argument passed to the script.

Arguments make scripts more flexible because the same script can work with different values.

## 2. Passing Arguments to a Bash Script

Let's create a simple script that accepts a username.

### Create a Script

```bash
nano welcome.sh
```

Add the following content:

```bash
#!/bin/bash

echo "Welcome, $1"
```

Save the file.

### Execute the Script

```bash
bash welcome.sh Vignesh
```

Output:

```text
Welcome, Vignesh
```

Now try another name:

```bash
bash welcome.sh Arun
```

Output:

```text
Welcome, Arun
```

The script accepts different values without changing its code.

## 3. Understanding $0, $1, $2 and $@

Bash provides special variables to access script arguments.

| Variable | Meaning |
|---|---|
| `$0` | Script name or path used to execute it |
| `$1` | First argument |
| `$2` | Second argument |
| `$3` | Third argument |
| `$@` | All positional arguments |
| `$#` | Number of positional arguments |

### Example

Create a file:

```bash
nano arguments.sh
```

Add:

```bash
#!/bin/bash

echo "Script Name: $0"
echo "First Argument: $1"
echo "Second Argument: $2"
echo "Third Argument: $3"

echo "All Arguments: $@"
```

Execute:

```bash
bash arguments.sh Linux DevOps AWS
```

Output:

```text
Script Name: arguments.sh
First Argument: Linux
Second Argument: DevOps
Third Argument: AWS
All Arguments: Linux DevOps AWS
```

### Understanding $@ with Multiple Values

`$@` represents all arguments separately.

For example:

```bash
#!/bin/bash

for item in "$@"
do
    echo "Item: $item"
done
```

Execute:

```bash
bash arguments.sh Linux DevOps "AWS Cloud"
```

Output:

```text
Item: Linux
Item: DevOps
Item: AWS Cloud
```

Using `"$@"` preserves each argument as a separate value, including values containing spaces.

## 4. Checking the Number of Arguments ($#)

Sometimes a script needs a specific number of arguments.

For example, a backup script may require a source directory and a destination directory.

We can use `$#` to count the arguments.

### Example

```bash
#!/bin/bash

echo "Number of Arguments: $#"
```

Execute:

```bash
bash count.sh Linux DevOps AWS
```

Output:

```text
Number of Arguments: 3
```

### Check Whether an Argument Is Provided

```bash
#!/bin/bash

if [ "$#" -eq 0 ]; then
    echo "Please provide an argument"
    exit 1
fi

echo "Argument received: $1"
```

Execute without an argument:

```bash
bash check.sh
```

Output:

```text
Please provide an argument
```

Execute with an argument:

```bash
bash check.sh Linux
```

Output:

```text
Argument received: Linux
```

This helps prevent scripts from running without required information.

## 5. Using Arguments in Real Scripts

Let's create a script that accepts a directory name and checks whether it exists.

```bash
#!/bin/bash

if [ "$#" -ne 1 ]; then
    echo "Usage: bash check-directory.sh directory_name"
    exit 1
fi

directory="$1"

if [ -d "$directory" ]; then
    echo "Directory exists: $directory"
else
    echo "Directory not found: $directory"
fi
```

Execute:

```bash
bash check-directory.sh Documents
```

The script checks whether the provided directory exists in the current working directory.

Here:

- `$#` checks the number of arguments.
- `$1` stores the directory name.
- `-d` checks whether the directory exists.
- `exit 1` stops the script with a failure status.

## 6. What Are Exit Codes?

An **exit code** is a number returned by a command or script after execution.

It tells whether the operation completed successfully or failed.

In Linux:

- `0` – Success.
- Non-zero – Failure or another specific status.

For example, when a command executes successfully, it usually returns `0`.

When a command fails, it returns a non-zero value.

### Example: Successful Command

```bash
ls
echo $?
```

Possible output:

```text
0
```

The `ls` command completed successfully.

### Example: Failed Command

```bash
ls /wrong-directory
echo $?
```

Possible output:

```text
2
```

The directory does not exist, so the command returns a non-zero exit code.

The exact non-zero value depends on the command and type of error.

## 7. Understanding $?

The special variable `$?` stores the exit code of the most recently executed command.

Example:

```bash
#!/bin/bash

mkdir test-folder

echo "Exit Code: $?"
```

If the directory is created successfully, the output is:

```text
Exit Code: 0
```

**Important:** `$?` must be checked immediately after the command you want to test.

If you execute another command first, `$?` will contain the exit code of that newer command.

## 8. Using the exit Command

The `exit` command stops a script and returns an exit code.

### Successful Exit

```bash
#!/bin/bash

echo "Script completed successfully"

exit 0
```

### Failed Exit

```bash
#!/bin/bash

echo "Something went wrong"

exit 1
```

### Why Are Exit Codes Important?

Exit codes are useful when:

- Checking command success or failure.
- Running scripts from other scripts.
- Automating application deployments.
- Monitoring scheduled jobs.
- Detecting failed backup operations.

For example, a deployment script can return `0` when deployment succeeds and a non-zero code when it fails.

## 9. Handling Errors in Bash Scripts

Error handling means identifying problems and responding appropriately.

A good script should not continue blindly when an important operation fails.

For example, imagine a script that:

1. Creates a backup directory.
2. Copies application files.
3. Displays a success message.

If the copy operation fails, the script should not display a success message.

### Basic Error Handling with if

```bash
#!/bin/bash

mkdir -p backup

if cp important.txt backup/; then
    echo "Backup completed successfully"
else
    echo "Backup failed"
    exit 1
fi
```

Here, the `if` statement checks whether the copy command succeeds.

If the command succeeds, the first block runs.

Otherwise, the error message is displayed and the script exits with status `1`.

## 10. Using set -e, set -u and set -o pipefail

Bash provides special options to help detect errors.

### set -e

Stops the script when a simple command fails in many common situations.

Example:

```bash
#!/bin/bash

set -e

echo "Starting script"

ls /wrong-directory

echo "Script completed"
```

Because the `ls` command fails, the script normally stops before displaying the final message.

**Note:** `set -e` has exceptions, especially inside conditions, loops, and command lists. It should not be treated as complete error handling.

### set -u

Treats the use of an unset variable as an error.

Example:

```bash
#!/bin/bash

set -u

echo "$username"
```

If `username` has not been defined, Bash reports an error instead of silently treating it as an empty value.

### set -o pipefail

Normally, a pipeline's exit status is based on its last command.

`pipefail` makes the pipeline return a failure if a command in the pipeline fails.

Example:

```bash
#!/bin/bash

set -o pipefail

cat /wrong-file | grep "Linux"

echo "Exit Code: $?"
```

Without `pipefail`, the pipeline could report success if the last command succeeds, even when an earlier command failed.

With `pipefail`, the pipeline reports the failure.

### Using Them Together

A common starting point for Bash scripts is:

```bash
#!/bin/bash

set -euo pipefail
```

This enables:

- `-e` – Exit on many unhandled command failures.
- `-u` – Treat unset variables as errors.
- `-o pipefail` – Detect failures inside pipelines.

These options improve error detection, but important operations should still have explicit error handling.

## 11. Using if to Handle Command Failures

A safer approach for important operations is to check the command directly.

For example, checking whether a service is running:

```bash
#!/bin/bash

service_name="ssh"

if systemctl is-active --quiet "$service_name"; then
    echo "SSH service is running"
else
    echo "SSH service is not running"
    exit 1
fi
```

Here:

- `systemctl is-active` checks the service status.
- `--quiet` suppresses normal output.
- `if` checks the command's exit status.
- `exit 1` indicates failure.

This approach is useful for monitoring and deployment scripts.

## 12. Logging Errors and Messages

When scripts run automatically, we may not always watch the terminal.

So, it is useful to save script messages in a log file.

### Redirect Output to a Log File

```bash
#!/bin/bash

echo "Starting backup"

date

echo "Backup process completed"
```

Execute:

```bash
bash backup.sh > backup.log 2>&1
```

This redirects:

- Standard output (stdout) to `backup.log`.
- Standard error (stderr) to the same file.

### Understanding the Redirection

| Symbol | Meaning |
|---|---|
| `>` | Redirect standard output |
| `2>` | Redirect standard error |
| `2>&1` | Send standard error to the same destination as standard output |
| `>>` | Append output instead of replacing the file |

### Append Messages to a Log File

```bash
echo "Backup started" >> backup.log
```

This adds a new message without removing existing log entries.

## 13. Real-World Bash Script Example

Now let's combine arguments, conditions, exit codes, and error handling.

We will create a script that checks a directory and reports its status.

### Create the Script

```bash
nano directory-check.sh
```

Add the following content:

```bash
#!/bin/bash

set -u

# Check required argument
if [ "$#" -ne 1 ]; then
    echo "Usage: bash directory-check.sh directory_name" >&2
    exit 1
fi

# Store directory name
directory="$1"

echo "Checking directory: $directory"

# Check whether directory exists
if [ -d "$directory" ]; then

    echo "Directory exists"

    echo "Directory details:"
    ls -ld "$directory"

    exit 0

else

    echo "Error: Directory not found" >&2

    exit 1

fi
```

### Execute the Script

Check an existing directory:

```bash
bash directory-check.sh Documents
```

Possible output:

```text
Checking directory: Documents
Directory exists
Directory details:
drwxr-xr-x ...
```

Check a directory that does not exist:

```bash
bash directory-check.sh unknown-folder
```

Output:

```text
Checking directory: unknown-folder
Error: Directory not found
```

Check the script exit code:

```bash
echo $?
```

If the directory exists:

```text
0
```

If the directory does not exist:

```text
1
```

### Understanding the Script

1. `set -u` detects unset variables.
2. `$#` checks the number of arguments.
3. `$1` stores the directory name.
4. `-d` checks whether the directory exists.
5. `>&2` sends an error message to standard error.
6. `exit 0` indicates success.
7. `exit 1` indicates failure.

This is a simple example of a script that validates input and reports errors clearly.

## 14. Why Are These Concepts Important in DevOps?

DevOps engineers use Bash scripts for automation.

Arguments and error handling make these scripts more reliable.

| Concept | DevOps Example |
|---|---|
| Arguments | Pass application names to deployment scripts |
| `$#` | Validate required input |
| `$?` | Check command success or failure |
| `exit` | Return deployment status |
| `set -e` | Stop after many unhandled command failures |
| `set -u` | Detect missing variables |
| `pipefail` | Detect failures inside command pipelines |
| Logging | Record backup and deployment activities |

For example, during application deployment, a script may:

1. Accept an application directory as an argument.
2. Check whether the directory exists.
3. Execute deployment commands.
4. Detect command failures.
5. Save error messages in a log file.
6. Return an exit code.

This helps automation systems identify whether a deployment succeeded or failed.

## Key Takeaways

- Arguments pass information to Bash scripts.
- `$0` represents the script name or execution path.
- `$1`, `$2`, and `$3` represent positional arguments.
- `$@` represents all arguments.
- `$#` gives the number of arguments.
- `$?` stores the previous command's exit code.
- Exit code `0` generally means success.
- Non-zero exit codes indicate failure or another status.
- `exit` stops a script and returns a status.
- `set -e`, `set -u`, and `set -o pipefail` help detect errors.
- Logging helps track script execution and failures.

Arguments and error handling are essential for building reliable Bash automation scripts in Linux and DevOps environments.
