---
layout: post
title: "Variables, Conditions, Loops & Functions"
date: 2026-12-19 13:05:00 +0000
categories: [DevOps, Linux Administration]
tags: [linux, bash, scripting]
mermaid: true
---

In the previous topic, we learned how to create and execute a Bash script.

But real-world scripts need more than just executing commands one by one.

Sometimes, we need to:

- Store information.
- Accept input from users.
- Make decisions based on conditions.
- Repeat commands automatically.
- Reuse the same commands in different places.

Bash provides variables, conditions, loops, and functions to perform these tasks.

Let's understand each concept with simple examples.

## 1. What Are Variables in Bash?

A **variable** is a named place used to store information.

For example, we can store:

- A username.
- A server name.
- A directory path.
- A number.
- An application name.

Instead of writing the same value multiple times, we can store it in a variable and reuse it.

### Creating a Variable

Create a file:

```bash
nano variables.sh
```

Add the following content:

```bash
#!/bin/bash

name="Vignesh"
age=23

echo "My name is $name"
echo "My age is $age"
```

Run the script:

```bash
bash variables.sh
```

Output:

```text
My name is Vignesh
My age is 23
```

### Understanding the Code

- `name` – Variable name.
- `"Vignesh"` – Stored value.
- `$name` – Accesses the variable value.
- `echo` – Displays the value.

**Important:** Do not add spaces around the `=` symbol when assigning a variable.

Correct:

```bash
name="Vignesh"
```

Incorrect:

```bash
name = "Vignesh"
```

## 2. Using Variables in Bash

We can use variables in different commands.

For example, let's store a directory name and create that directory.

```bash
#!/bin/bash

directory="backup"

mkdir -p "$directory"

echo "Directory created: $directory"
```

Output:

```text
Directory created: backup
```

Here, `mkdir -p` creates the directory if it does not already exist.

### Using Variables with Linux Commands

We can also store the output of a command in a variable.

This is called **Command Substitution**.

Example:

```bash
#!/bin/bash

current_user=$(whoami)
current_date=$(date)

echo "Current User: $current_user"
echo "Current Date: $current_date"
```

The command inside `$(...)` executes, and its output is stored in the variable.

## 3. Reading User Input

Sometimes, a script needs information from the person running it.

Bash provides the `read` command to accept user input.

Example:

```bash
#!/bin/bash

echo "Enter your name:"

read name

echo "Welcome, $name!"
```

Output:

```text
Enter your name:
Vignesh
Welcome, Vignesh!
```

### Using read with a Message

We can use `-p` to display a message while accepting input.

```bash
#!/bin/bash

read -p "Enter your username: " username

echo "Welcome, $username"
```

This makes the script shorter and easier to understand.

## 4. Understanding Conditions

A condition allows a script to make decisions.

For example:

- If disk usage is high, display a warning.
- If a file exists, continue execution.
- If a service is running, display its status.

Bash uses `if`, `else`, and `elif` to handle conditions.

### Basic if Statement

Example:

```bash
#!/bin/bash

age=20

if [ "$age" -ge 18 ]; then
    echo "You are eligible"
fi
```

Output:

```text
You are eligible
```

### Understanding the Code

- `if` – Starts a condition.
- `[ ... ]` – Checks the condition.
- `-ge` – Means greater than or equal to.
- `then` – Executes commands when the condition is true.
- `fi` – Ends the if statement.

### if and else

The `else` block runs when the condition is false.

```bash
#!/bin/bash

age=16

if [ "$age" -ge 18 ]; then
    echo "You are eligible"
else
    echo "You are not eligible"
fi
```

Output:

```text
You are not eligible
```

### if, elif and else

Use `elif` when you need to check multiple conditions.

```bash
#!/bin/bash

marks=75

if [ "$marks" -ge 90 ]; then
    echo "Grade A"

elif [ "$marks" -ge 60 ]; then
    echo "Grade B"

else
    echo "Grade C"
fi
```

Output:

```text
Grade B
```

The script checks conditions from top to bottom and executes the first matching block.

## 5. Comparison Operators

Bash provides different operators to compare values.

### Numeric Comparison Operators

| Operator | Meaning |
|---|---|
| `-eq` | Equal to |
| `-ne` | Not equal to |
| `-gt` | Greater than |
| `-lt` | Less than |
| `-ge` | Greater than or equal to |
| `-le` | Less than or equal to |

Example:

```bash
#!/bin/bash

number=10

if [ "$number" -gt 5 ]; then
    echo "Number is greater than 5"
fi
```

### String Comparison Operators

| Operator | Meaning |
|---|---|
| `=` | Equal |
| `!=` | Not equal |
| `-z` | String is empty |
| `-n` | String is not empty |

Example:

```bash
#!/bin/bash

username="admin"

if [ "$username" = "admin" ]; then
    echo "Administrator user"
else
    echo "Normal user"
fi
```

### File and Directory Conditions

Bash can also check whether files and directories exist.

| Operator | Meaning |
|---|---|
| `-f` | Checks whether a regular file exists |
| `-d` | Checks whether a directory exists |
| `-e` | Checks whether a file or directory exists |
| `-r` | Checks whether a file is readable |
| `-w` | Checks whether a file is writable |
| `-x` | Checks whether a file is executable |

Example:

```bash
#!/bin/bash

if [ -f "/etc/passwd" ]; then
    echo "File exists"
else
    echo "File not found"
fi
```

This checks whether `/etc/passwd` is a regular file.

## 6. Using case Statements

A `case` statement is useful when we need to choose between multiple options.

For example, a script may allow users to select an operation.

```bash
#!/bin/bash

echo "1. Start"
echo "2. Stop"
echo "3. Restart"

read -p "Choose an option: " choice

case "$choice" in
    1)
        echo "Starting service"
        ;;
    2)
        echo "Stopping service"
        ;;
    3)
        echo "Restarting service"
        ;;
    *)
        echo "Invalid option"
        ;;
esac
```

### Understanding the Code

- `case` – Starts the selection.
- `1)`, `2)`, `3)` – Different options.
- `;;` – Ends an option.
- `*)` – Handles any other input.
- `esac` – Ends the case statement.

This is useful for creating simple menu-based scripts.

## 7. Understanding Loops

Sometimes, we need to execute the same command multiple times.

Instead of writing the command repeatedly, we can use a **loop**.

A loop repeats a set of commands based on a condition or a list of values.

Bash provides three commonly used loops:

1. `for` loop
2. `while` loop
3. `until` loop

## 8. for Loop

A `for` loop executes commands for each value in a list.

Example:

```bash
#!/bin/bash

for name in Vignesh Arun Kumar
do
    echo "Welcome, $name"
done
```

Output:

```text
Welcome, Vignesh
Welcome, Arun
Welcome, Kumar
```

The loop takes each name and executes the `echo` command.

### Using for Loop with Numbers

```bash
#!/bin/bash

for number in 1 2 3 4 5
do
    echo "Number: $number"
done
```

Output:

```text
Number: 1
Number: 2
Number: 3
Number: 4
Number: 5
```

### Using for Loop with a Range

Bash also supports number ranges.

```bash
#!/bin/bash

for number in {1..5}
do
    echo "$number"
done
```

This prints numbers from 1 to 5.

## 9. while Loop

A `while` loop continues executing commands as long as its condition is true.

Example:

```bash
#!/bin/bash

number=1

while [ "$number" -le 5 ]
do
    echo "Number: $number"

    number=$((number + 1))
done
```

Output:

```text
Number: 1
Number: 2
Number: 3
Number: 4
Number: 5
```

### Understanding the Code

- `number=1` – Starts with 1.
- `while` – Checks the condition.
- `-le 5` – Checks whether the number is less than or equal to 5.
- `number=$((number + 1))` – Increases the number by 1.
- `done` – Ends the loop.

**Important:** Always make sure the loop condition eventually becomes false. Otherwise, the script may run continuously.

## 10. until Loop

An `until` loop works in the opposite way to a `while` loop.

It continues executing commands until the condition becomes true.

Example:

```bash
#!/bin/bash

number=1

until [ "$number" -gt 5 ]
do
    echo "Number: $number"

    number=$((number + 1))
done
```

Output:

```text
Number: 1
Number: 2
Number: 3
Number: 4
Number: 5
```

### while vs until

| while | until |
|---|---|
| Runs while the condition is true | Runs until the condition becomes true |
| Stops when the condition is false | Stops when the condition is true |

Both loops are useful for controlling repeated operations.

## 11. What Are Functions?

A **function** is a reusable block of commands.

Instead of writing the same commands multiple times, we can create a function and call it whenever needed.

Functions make scripts easier to organize and maintain.

### Creating a Function

Example:

```bash
#!/bin/bash

welcome() {
    echo "Welcome to Bash Scripting"
}

welcome
```

Output:

```text
Welcome to Bash Scripting
```

### Understanding the Code

- `welcome()` – Defines a function named welcome.
- `{ ... }` – Contains the commands inside the function.
- `welcome` – Calls the function.

A function does not execute just because it is defined. We must call it.

## 12. Functions with Arguments

Functions can also receive values.

These values are called arguments.

Example:

```bash
#!/bin/bash

welcome() {
    echo "Welcome, $1"
}

welcome "Vignesh"
welcome "Arun"
```

Output:

```text
Welcome, Vignesh
Welcome, Arun
```

Inside the function:

- `$1` – First argument.
- `$2` – Second argument.
- `$3` – Third argument.

Example with two arguments:

```bash
#!/bin/bash

show_details() {
    echo "Name: $1"
    echo "Role: $2"
}

show_details "Vignesh" "DevOps Learner"
```

Output:

```text
Name: Vignesh
Role: DevOps Learner
```

## 13. Real-World Bash Script Example

Now let's combine variables, conditions, and functions in one simple script.

We will create a script that checks whether a particular Linux service is running.

### Create the Script

```bash
nano service-check.sh
```

Add the following content:

```bash
#!/bin/bash

service_name="ssh"

check_service() {

    if systemctl is-active --quiet "$service_name"; then

        echo "$service_name service is running"

    else

        echo "$service_name service is not running"

    fi
}

echo "Checking Linux Service..."

check_service
```

Save the file and execute:

```bash
bash service-check.sh
```

Possible output:

```text
Checking Linux Service...
ssh service is running
```

### Understanding the Script

1. `service_name` stores the service name.
2. `check_service()` defines a reusable function.
3. `systemctl is-active --quiet` checks whether the service is active.
4. `if` checks the result.
5. The function displays the service status.
6. `check_service` executes the function.

This is a simple example of how Bash scripting can automate Linux administration tasks.

## 14. Why Are These Concepts Important in DevOps?

Variables, conditions, loops, and functions are used in many automation tasks.

| Concept | DevOps Example |
|---|---|
| Variables | Store application names and directory paths |
| Conditions | Check whether a service is running |
| for Loop | Process multiple files |
| while Loop | Repeat monitoring operations |
| until Loop | Wait until a condition is satisfied |
| Functions | Reuse deployment and backup commands |

These concepts help create organized and reusable automation scripts.

## Key Takeaways

- Variables store information for later use.
- `read` accepts input from users.
- `if`, `elif`, and `else` help make decisions.
- Comparison operators check numbers, strings, and files.
- `case` handles multiple choices.
- `for`, `while`, and `until` repeat commands.
- Functions allow us to reuse commands.
- Function arguments pass values into functions.
- Combining these concepts helps build useful DevOps automation scripts.

Understanding these fundamentals will help you write more powerful Bash scripts for Linux server administration and DevOps automation.
