---
layout: post
title: "Bash Script Structure and Execution"
date: 2026-12-28 11:00:00 +0000
categories: [DevOps, Bash & Python Scripting]
tags: [bash, scripting, automation]
mermaid: true
---

## 1. What Is Bash Scripting?

Bash scripting is a way to automate tasks in Linux by writing multiple commands inside a file and executing them together.

**Bash** stands for Bourne Again Shell. It is a command-line shell commonly used in Linux systems.

Normally, we execute commands one by one in the terminal.

For example:

```bash
mkdir backup
cd backup
touch file.txt
ls
```

If we need to perform the same operations repeatedly, typing every command manually takes time.

Instead, we can write these commands in a Bash script and execute them whenever required.

A Bash script is simply a text file containing Bash commands.

## 2. Why Is Bash Scripting Important in DevOps?

DevOps engineers often perform repetitive tasks such as:

- Creating directories and files.
- Managing application processes.
- Checking disk and memory usage.
- Managing backups.
- Monitoring log files.
- Starting and stopping services.
- Automating deployment tasks.

Bash scripting helps automate these activities.

### Example: Manual vs Automated Execution

**Without a script:**

```bash
mkdir backup
cp application.log backup/
date
```

**With a script:**

```bash
#!/bin/bash

mkdir -p backup
cp application.log backup/
date
```

Instead of entering every command separately, we can save the commands in a file and execute the script.

## 3. Understanding Bash Script Structure

A Bash script usually contains three important parts:

1. Shebang
2. Commands and instructions
3. Script execution

Let's understand each part.

### Shebang

A shebang is the first line of a script. It tells the operating system which interpreter should execute the script.

Example:

```bash
#!/bin/bash
```

Here:

- `#!` identifies the interpreter directive.
- `/bin/bash` specifies the Bash interpreter.

When we execute the script directly, this line helps the system identify which interpreter to use.

### Commands and Instructions

After the shebang, we write the commands that should run.

Example:

```bash
#!/bin/bash

echo "Welcome to Bash Scripting"
date
pwd
```

Here:

- `echo` displays a message.
- `date` displays the current date and time.
- `pwd` displays the current working directory.

### Comments

Comments are used to explain what a script or command does.

A comment starts with `#`.

Example:

```bash
#!/bin/bash

# Display a welcome message
echo "Welcome to Linux"

# Show the current date
date
```

Bash ignores these comments during normal script execution.

## 4. Creating Your First Bash Script

Let's create a simple Bash script on Ubuntu.

### Step 1: Create a Script File

Open your terminal and create a file:

```bash
nano hello.sh
```

The `.sh` extension is commonly used for shell scripts.

### Step 2: Write the Script

Add the following content:

```bash
#!/bin/bash

echo "Hello, Welcome to Bash Scripting!"

echo "Your current user:"
whoami

echo "Current directory:"
pwd

echo "Current date:"
date
```

### Step 3: Save the File

If you are using Nano:

1. Press `Ctrl + O` to save.
2. Press `Enter` to confirm the filename.
3. Press `Ctrl + X` to exit.

Your script is now saved as `hello.sh`.

## 5. Understanding Script Execution Methods

There are different ways to execute a Bash script.

### Method 1: Execute Using Bash

You can run a script by passing its filename to the Bash interpreter.

```bash
bash hello.sh
```

Bash reads the file and executes its commands.

This method does not require the script to have executable permission.

### Method 2: Execute Using the Source Path

You can execute the script using its path.

```bash
/bin/bash hello.sh
```

This directly specifies the Bash interpreter.

### Method 3: Execute Directly

To execute a script directly, first give it executable permission.

```bash
chmod +x hello.sh
```

Now run:

```bash
./hello.sh
```

The `./` indicates that the script is located in the current directory.

The operating system uses the shebang to select the interpreter.

## 6. Understanding File Permissions

Linux uses file permissions to control who can read, write, and execute files.

When you create a script, it may not have executable permission.

Check its permissions:

```bash
ls -l hello.sh
```

Example output:

```text
-rw-r--r-- 1 user user 150 Dec 28 10:00 hello.sh
```

The permission string indicates that the file is readable and writable by its owner, but it is not executable.

After running:

```bash
chmod +x hello.sh
```

Check again:

```bash
ls -l hello.sh
```

Example output:

```text
-rwxr-xr-x 1 user user 150 Dec 28 10:00 hello.sh
```

The `x` permission indicates that the file can be executed.

## 7. Understanding the Current Working Directory

A script can access files using relative or absolute paths.

The current working directory is important when a script uses relative paths.

Consider this command:

```bash
touch output.txt
```

When executed, the file is created in the current working directory of the process.

It is not automatically created in the directory where the script is stored.

To check the current working directory:

```bash
pwd
```

### Script Directory vs Current Working Directory

These two locations can be different.

For example:

```text
/home/user/scripts/backup.sh
/home/user/projects/
```

If you execute the script while your terminal is in `/home/user/projects/`, a relative file path such as `output.txt` refers to that working directory.

To identify the directory containing the running script, Bash provides:

```bash
SCRIPT_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
```

Now you can use:

```bash
echo "$SCRIPT_DIR"
```

This helps scripts locate files relative to their own location.

## 8. Using the Bash Interpreter Path

Different Linux systems may have Bash installed at different locations.

A common location is:

```bash
/bin/bash
```

You can check the available Bash executable using:

```bash
which bash
```

Example output:

```text
/usr/bin/bash
```

You can also use:

```bash
command -v bash
```

This displays the Bash command available through your current PATH.

The shebang should point to a valid interpreter path on the target system.

## 9. Running Scripts from Another Directory

You do not need to move into the script directory every time you execute a script.

You can provide its full path.

Example:

```bash
bash /home/user/scripts/hello.sh
```

If the script has executable permission:

```bash
/home/user/scripts/hello.sh
```

You can also execute it using a relative path:

```bash
./scripts/hello.sh
```

The path must correctly identify the script from your current working directory.

## 10. Common Bash Script Errors

Beginners may encounter a few common problems while executing scripts.

### Error 1: Permission Denied

Example:

```text
bash: ./hello.sh: Permission denied
```

**Reason:** The script does not have executable permission, or the directory does not allow execution.

**Solution:**

```bash
chmod +x hello.sh
./hello.sh
```

Alternatively, execute it through Bash:

```bash
bash hello.sh
```

### Error 2: No Such File or Directory

Example:

```text
bash: hello.sh: No such file or directory
```

**Reason:** The file does not exist at the specified path, or the current directory is different.

**Solution:**

Check your current directory:

```bash
pwd
```

List available files:

```bash
ls
```

Then provide the correct script path.

### Error 3: Bad Interpreter

Example:

```text
bash: ./hello.sh: bad interpreter: No such file or directory
```

**Possible reason:** The interpreter path in the shebang is incorrect.

Check the interpreter:

```bash
command -v bash
```

Update the shebang to a valid path.

A script created on Windows may also contain Windows-style line endings (`CRLF`). On Linux, convert it to Unix-style line endings (`LF`) if necessary.

For example:

```bash
sed -i 's/\r$//' hello.sh
```

Then execute it again.

## 11. Complete Bash Script Execution Workflow

The following diagram shows how a basic Bash script is created and executed.

```mermaid
flowchart TD
    A["Create Script File"] --> B["Write Bash Commands"]
    B --> C["Add Shebang"]
    C --> D["Save Script"]
    D --> E["Choose Execution Method"]
    E --> F{"How to Execute?"}
    F -->|"Using Bash"| G["bash hello.sh"]
    F -->|"Direct Execution"| H["chmod +x hello.sh"]
    H --> I["./hello.sh"]
    G --> J["Bash Executes Commands"]
    I --> J
    J --> K["Display Output"]
```

## 12. Good Practices for Bash Scripts

Follow these practices when writing Bash scripts:

- Always use a suitable shebang.
- Choose meaningful script filenames.
- Add comments when they improve understanding.
- Use clear and meaningful command names.
- Check file paths before performing file operations.
- Use executable permissions only when required.
- Test scripts before using them in production.
- Avoid hardcoding sensitive information such as passwords and API keys.
- Keep scripts organized and easy to maintain.

## Key Takeaways

- Bash scripting automates Linux command-line tasks.
- A Bash script is a text file containing shell commands.
- The shebang identifies the interpreter used for direct execution.
- The `.sh` extension is commonly used for Bash scripts.
- `bash script.sh` executes a script through Bash.
- `chmod +x` adds executable permission.
- `./script.sh` executes a script from the current directory.
- The current working directory and script directory are not necessarily the same.
