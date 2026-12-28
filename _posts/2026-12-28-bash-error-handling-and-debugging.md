---
layout: post
title: "Exit Codes, Error Handling & Debugging"
date: 2026-12-28 11:20:00 +0000
categories: [DevOps, Bash & Python Scripting]
tags: [bash, scripting, debugging, error-handling]
mermaid: true
---

## 1. Understanding Exit Codes in Linux

Whenever a command or script finishes execution, it returns a numeric value called an **exit code** or **exit status**.

An exit code tells us whether the command completed successfully or encountered a problem.

In Linux:

- `0` means success.
- A non-zero value indicates failure or another status.

For example, when a deployment script runs, its exit code helps us determine whether the deployment completed successfully.

### Example

Run a successful command:

```bash
ls
echo $?
```

Output:

```text
0
```

Now run a command that does not exist:

```bash
unknowncommand
echo $?
```

Possible output:

```text
bash: unknowncommand: command not found
127
```

Here, `127` indicates that the command could not be found.

Exit codes help scripts make decisions based on command results.

## 2. The `$?` Special Variable

The `$?` variable stores the exit status of the most recently executed command.

We can use it to check whether a command succeeded or failed.

Example:

```bash
#!/bin/bash

mkdir -p /tmp/devops-test

echo "Exit code: $?"
```

Output:

```text
Exit code: 0
```

The directory creation command completed successfully.

### Checking Command Success

```bash
#!/bin/bash

mkdir -p /tmp/devops-test

if [ "$?" -eq 0 ]; then
    echo "Directory created successfully"
else
    echo "Directory creation failed"
fi
```

Output:

```text
Directory created successfully
```

**Important:** `$?` changes after every command. Check it immediately after the command whose status you need.

For example:

```bash
mkdir -p /tmp/devops-test

echo "Checking directory"

echo "$?"
```

The last `echo` command's status is displayed, not the earlier `mkdir` status.

For this reason, using `if command; then ...` is often clearer and safer.

## 3. Success and Failure Status Codes

Linux commands commonly use different exit codes to indicate different results.

Some frequently encountered values are:

| Exit Code | Meaning |
|---:|---|
| `0` | Success |
| `1` | General error |
| `2` | Incorrect command usage or invalid arguments in many utilities |
| `126` | Command found but cannot be executed |
| `127` | Command not found |
| `128 + N` | Process terminated by signal N |

The exact meaning of many non-zero codes depends on the command.

### Example: Checking File Existence

```bash
#!/bin/bash

file="application.log"

test -f "$file"

echo "Exit code: $?"
```

If the file exists as a regular file:

```text
Exit code: 0
```

If it does not exist:

```text
Exit code: 1
```

The `test` command returns success when its condition is true and failure when it is false.

## 4. Using exit in Bash Scripts

The `exit` command stops script execution and returns an exit status to the calling process.

### Successful Exit

```bash
#!/bin/bash

echo "Script completed successfully"

exit 0
```

Output:

```text
Script completed successfully
```

### Failure Exit

```bash
#!/bin/bash

echo "Error: Configuration file missing"

exit 1
```

Output:

```text
Error: Configuration file missing
```

The script stops with exit status `1`.

### Checking the Script's Exit Code

Save the previous script as `test.sh`.

Execute:

```bash
bash test.sh
echo $?
```

Output:

```text
Error: Configuration file missing
1
```

The second command displays the exit status returned by the script.

### Why Use exit Codes?

Exit codes are important when scripts are connected to other automation tools.

For example:

- CI/CD pipelines can detect failed deployment scripts.
- Monitoring systems can identify unsuccessful checks.
- Backup automation can report failed backup operations.
- Other scripts can decide whether to continue execution.

## 5. Understanding Command Failure

A command may fail for different reasons.

Common reasons include:

- File does not exist.
- Permission is denied.
- Required software is not installed.
- Invalid command arguments are provided.
- Network connection fails.
- A service is unavailable.

Example:

```bash
#!/bin/bash

cat /etc/missing-config.conf

echo "Script continues running"
```

Possible output:

```text
cat: /etc/missing-config.conf: No such file or directory
Script continues running
```

Even though `cat` failed, the next command still executed.

By default, Bash does not automatically stop the entire script when a command fails.

We need to handle failures explicitly.

## 6. Using && and || for Error Handling

Bash provides `&&` and `||` operators to control command execution based on success or failure.

### AND Operator (`&&`)

The second command runs only if the first command succeeds.

Example:

```bash
mkdir -p /tmp/app-data && echo "Directory created"
```

Output:

```text
Directory created
```

If directory creation fails, the message is not displayed.

### OR Operator (`||`)

The second command runs only if the first command fails.

Example:

```bash
cat /missing-file.txt || echo "Unable to read the file"
```

Output:

```text
cat: /missing-file.txt: No such file or directory
Unable to read the file
```

### Combining Both Operators

```bash
mkdir -p /tmp/app-data && echo "Success" || echo "Failed"
```

This executes:

- `Success` if directory creation succeeds.
- `Failed` if the command chain fails.

**Important:** With multiple commands, `&&` and `||` are evaluated in left-to-right lists. For more complex operations, use `if` statements to make the intended error-handling flow clear.

## 7. Conditional Error Handling with if

Using `if` is one of the clearest ways to handle command failures.

Instead of checking `$?` separately, we can place the command directly inside the condition.

### Example: Checking Directory Creation

```bash
#!/bin/bash

if mkdir -p /tmp/application-data; then
    echo "Directory created successfully"
else
    echo "Failed to create directory"
    exit 1
fi

echo "Continuing script execution"
```

Here:

- Bash executes `mkdir`.
- If the command succeeds, the `then` block runs.
- If the command fails, the `else` block runs.
- `exit 1` stops the script when directory creation fails.

### Example: Checking Whether a Service Is Running

```bash
#!/bin/bash

if systemctl is-active --quiet nginx; then
    echo "Nginx is running"
else
    echo "Nginx is not running"
fi
```

Possible output:

```text
Nginx is running
```

The output depends on the actual service status.

`systemctl is-active --quiet` returns a successful exit status when the service is active.

## 8. Using set -e, set -u and set -o pipefail

Bash provides special options that help detect common scripting problems.

These options are often combined in automation scripts.

### set -e

The `set -e` option tells Bash to exit when a command fails in many normal execution contexts.

Example:

```bash
#!/bin/bash

set -e

echo "Starting script"

cat /missing-file.txt

echo "This message will not normally execute"
```

Possible output:

```text
Starting script
cat: /missing-file.txt: No such file or directory
```

The script stops after the failed `cat` command.

**Important:** `set -e` has exceptions. Failures used in conditions, parts of `&&` or `||` lists, and some pipeline or function contexts may not cause an automatic exit. Do not rely on it as the only error-handling mechanism.

### set -u

The `set -u` option treats the use of an unset variable as an error.

Example:

```bash
#!/bin/bash

set -u

echo "$username"
```

Possible output:

```text
username: unbound variable
```

This helps identify variable names that were not initialized.

### set -o pipefail

Normally, a pipeline's exit status is the status of its last command.

The `pipefail` option makes a pipeline fail if any command in the pipeline fails, returning the status of the rightmost failed command.

Example:

```bash
#!/bin/bash

set -o pipefail

cat /missing-file.txt | sort

echo "Pipeline completed"
```

Without `pipefail`, `sort` may succeed even though `cat` failed.

With `pipefail`, the pipeline reports failure.

### Combining the Options

A common starting point for Bash automation scripts is:

```bash
#!/bin/bash

set -euo pipefail

echo "Script started"
```

This enables:

| Option | Purpose |
|---|---|
| `-e` | Exit on many unhandled command failures. |
| `-u` | Report use of unset variables. |
| `-o pipefail` | Detect failures inside pipelines. |

These options improve error detection, but explicit checks are still important for commands where failure is expected or needs special handling.

## 9. The trap Command

The `trap` command allows us to execute specific commands when a signal or shell event occurs.

It is commonly used for:

- Cleaning up temporary files.
- Handling interruptions.
- Displaying error information.
- Running cleanup operations before a script exits.

### Handling Script Exit

Use `trap` with `EXIT` to execute a command when the script exits.

Example:

```bash
#!/bin/bash

cleanup() {
    echo "Cleaning up temporary resources"
}

trap cleanup EXIT

echo "Running script"
echo "Task completed"
```

Output:

```text
Running script
Task completed
Cleaning up temporary resources
```

The cleanup function runs when the script exits normally or with an exit status.

### Handling Interruptions

Use `INT` to handle an interrupt signal, commonly generated by pressing `Ctrl + C`.

```bash
#!/bin/bash

trap 'echo "Script interrupted"' INT

echo "Press Ctrl+C to interrupt"

while true
do
    sleep 1
done
```

When the user presses `Ctrl + C`, the message is displayed.

This example demonstrates signal handling. A real automation script may also need to stop child processes and remove temporary resources.

### Cleaning Up Temporary Files

```bash
#!/bin/bash

temp_file=$(mktemp)

cleanup() {
    rm -f -- "$temp_file"
    echo "Temporary file removed"
}

trap cleanup EXIT

echo "Temporary data" > "$temp_file"

echo "Working with temporary file"
```

Output:

```text
Working with temporary file
Temporary file removed
```

Here:

- `mktemp` creates a temporary file.
- `temp_file` stores its path.
- `trap cleanup EXIT` registers the cleanup function.
- The temporary file is removed when the script exits.

## 10. Handling Errors in Functions

Functions can return exit statuses to indicate whether their operations succeeded.

We can check the function's status before continuing the script.

Example:

```bash
#!/bin/bash

check_directory() {
    local directory="$1"

    if [ -d "$directory" ]; then
        echo "Directory exists"
        return 0
    else
        echo "Directory not found"
        return 1
    fi
}

if check_directory "/etc"; then
    echo "Continuing execution"
else
    echo "Stopping script"
    exit 1
fi
```

Output:

```text
Directory exists
Continuing execution
```

Here:

- The function checks whether the directory exists.
- `return 0` indicates success.
- `return 1` indicates failure.
- The `if` statement handles the result.

Using function return statuses makes it easier to separate tasks and manage failures.

## 11. Debugging Bash Scripts with bash -x

**Debugging** means finding and fixing problems in a script.

Sometimes a script runs without showing the expected result. Debugging helps us understand which commands are executed and what values are used.

Bash provides tracing options to inspect script execution.

### Using bash -x

The `-x` option displays commands as Bash executes them.

Example:

```bash
#!/bin/bash

name="Vignesh"

echo "Welcome $name"
```

Execute:

```bash
bash -x welcome.sh
```

Output:

```text
+ name=Vignesh
+ echo 'Welcome Vignesh'
Welcome Vignesh
```

The lines starting with `+` show the commands being executed.

This helps us understand the script's execution flow.

### Using bash -n

The `-n` option checks a script for syntax errors without executing its commands.

Example:

```bash
bash -n welcome.sh
```

If there are no syntax errors, it normally produces no output.

If the script contains a syntax problem, Bash displays an error message.

This is useful before running important automation scripts.

## 12. Using set -x and set +x

We can enable and disable debugging directly inside a script.

### Enable Debugging

Use:

```bash
set -x
```

Bash starts displaying commands as they execute.

### Disable Debugging

Use:

```bash
set +x
```

Bash stops displaying execution traces.

Example:

```bash
#!/bin/bash

name="Vignesh"

set -x

echo "Welcome $name"
echo "Starting deployment"

set +x

echo "Deployment process finished"
```

Possible output:

```text
+ echo 'Welcome Vignesh'
Welcome Vignesh
+ echo 'Starting deployment'
Starting deployment
+ set +x
Deployment process finished
```

Debugging output is useful for finding problems in specific sections of a script.

**Security note:** Debug traces may expose passwords, tokens, or other sensitive values. Avoid enabling tracing around commands that handle secrets.

## 13. Common Bash Scripting Errors

Understanding common errors helps us write more reliable scripts.

### Error 1: Missing Spaces in Conditions

Incorrect:

```bash
if [ "$age" -gt 18]; then
    echo "Eligible"
fi
```

Correct:

```bash
if [ "$age" -gt 18 ]; then
    echo "Eligible"
fi
```

The test brackets require proper spacing.

### Error 2: Incorrect Variable Assignment

Incorrect:

```bash
name = "Vignesh"
```

Correct:

```bash
name="Vignesh"
```

Do not add spaces around `=` during variable assignment.

### Error 3: Using an Unset Variable

Problem:

```bash
echo "$server_name"
```

If the variable is not defined, it may produce an empty value.

With `set -u`, Bash reports an error instead.

Solution:

```bash
server_name="web01"
echo "$server_name"
```

Or provide a default:

```bash
echo "${server_name:-unknown}"
```

### Error 4: Missing Quotes Around Variables

Problem:

```bash
file_path="/home/user/my project/file.txt"

cat $file_path
```

The shell may split the path into multiple arguments because of the spaces.

Correct:

```bash
cat "$file_path"
```

### Error 5: Command Not Found

Example:

```bash
unknowncommand
```

Possible output:

```text
bash: unknowncommand: command not found
```

Check whether the command is installed and whether it is available in the system's `PATH`.

### Error 6: Permission Denied

Example:

```bash
./deploy.sh
```

Possible output:

```text
Permission denied
```

If the script does not have execute permission, you can add it:

```bash
chmod +x deploy.sh
```

Then execute it again:

```bash
./deploy.sh
```

You can also run a Bash script using:

```bash
bash deploy.sh
```

This does not require the script itself to have execute permission, although its interpreter and required files must still be accessible.

## 14. Practical Example: Deployment Script with Error Handling

Let's create a simple deployment script that checks the required directory and creates a deployment folder.

The script will:

1. Accept a deployment directory.
2. Validate the supplied argument.
3. Check whether the source directory exists.
4. Create the deployment directory.
5. Display success or failure messages.
6. Clean up temporary resources when the script exits.

### Step 1: Create the Script

Create a file named `deploy.sh`.

```bash
#!/bin/bash

set -u

cleanup() {
    echo "Deployment script finished."
}

trap cleanup EXIT

deploy_app() {
    local source_dir="$1"
    local deploy_dir="$2"

    if [ ! -d "$source_dir" ]; then
        echo "Error: Source directory not found."
        return 1
    fi

    if ! mkdir -p "$deploy_dir"; then
        echo "Error: Could not create deployment directory."
        return 1
    fi

    if ! cp -a "$source_dir/." "$deploy_dir/"; then
        echo "Error: Deployment copy failed."
        return 1
    fi

    echo "Application deployed successfully."
    echo "Deployment location: $deploy_dir"
}

if [ "$#" -ne 2 ]; then
    echo "Usage: $0 <source_directory> <deployment_directory>"
    exit 1
fi

if deploy_app "$1" "$2"; then
    exit 0
else
    exit 1
fi
```

### Step 2: Execute the Script

Suppose the application files are available in `/home/user/myapp`.

Run:

```bash
bash deploy.sh /home/user/myapp /var/www/myapp
```

Possible output:

```text
Application deployed successfully.
Deployment location: /var/www/myapp
Deployment script finished.
```

The actual result depends on the directory permissions and available files.

### Step 3: Check the Exit Code

After running the script:

```bash
echo $?
```

Output:

```text
0
```

A successful deployment returns exit status `0`.

If the source directory does not exist:

```bash
bash deploy.sh /home/user/missing-app /var/www/myapp
```

Possible output:

```text
Error: Source directory not found.
Deployment script finished.
```

Check the exit code:

```bash
echo $?
```

Output:

```text
1
```

### Understanding the Script

| Part | Purpose |
|---|---|
| `set -u` | Detects unset variables. |
| `cleanup()` | Defines cleanup operations. |
| `trap cleanup EXIT` | Runs cleanup when the script exits. |
| `deploy_app()` | Contains deployment operations. |
| `"$1"` | Receives the source directory. |
| `"$2"` | Receives the deployment directory. |
| `mkdir -p` | Creates the deployment directory. |
| `cp -a` | Copies files while preserving common file attributes. |
| `return 1` | Reports a function failure. |
| `exit 0` | Exits with success. |
| `exit 1` | Exits with failure. |

**Important:** This is a basic file-copy deployment example, not a complete production deployment workflow. Real deployments may also require application configuration, dependency installation, service management, health checks, and rollback handling.

## Key Takeaways

- Exit codes indicate whether commands or scripts succeeded or failed.
- `0` indicates success; non-zero values indicate failure or another status.
- `$?` stores the previous command's exit status.
- `exit` controls the final status of a script.
- `if`, `&&`, and `||` help handle command failures.
- `set -e`, `set -u`, and `pipefail` help detect common problems.
- `trap` allows cleanup and signal handling.
- `bash -x` helps debug script execution.
- `bash -n` checks syntax without executing the script.
- Proper error handling makes automation scripts more reliable.
