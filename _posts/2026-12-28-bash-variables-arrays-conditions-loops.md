---
layout: post
title: "Variables, Arrays, Conditions & Loops"
date: 2026-12-28 11:05:00 +0000
categories: [DevOps, Bash & Python Scripting]
tags: [bash, scripting, arrays, loops]
mermaid: true
---

## 1. Understanding Variables in Bash

A **variable** is a named place used to store information that a script can use later.

In Bash, variables can store values such as:

- Names
- Numbers
- File paths
- Command output
- Configuration values

For example, instead of writing the same directory path multiple times, we can store it in a variable and reuse it.

```bash
#!/bin/bash

name="Vignesh"
echo "$name"
```

Output:

```text
Vignesh
```

Here:

- `name` is the variable name.
- `Vignesh` is the stored value.
- `$name` accesses the variable's value.

Variables make scripts easier to read and maintain.

## 2. Declaring and Accessing Variables

In Bash, we can create a variable by assigning a value to a name.

### Variable Declaration

```bash
name="Vignesh"
age=25
city="Sathyamangalam"
```

**Important:** Do not add spaces around the `=` symbol.

Correct:

```bash
name="Vignesh"
```

Incorrect:

```bash
name = "Vignesh"
```

Bash treats spaces as command separators, so the second example does not create a variable.

### Accessing Variables

Use `$` before the variable name to access its value.

```bash
name="Vignesh"

echo "$name"
echo "My name is $name"
```

Output:

```text
Vignesh
My name is Vignesh
```

You can also use curly braces to clearly separate a variable name from surrounding text.

```bash
name="Vignesh"

echo "${name}_developer"
```

Output:

```text
Vignesh_developer
```

### Reading User Input

The `read` command accepts input from the user.

```bash
#!/bin/bash

echo "Enter your name:"
read name

echo "Welcome, $name!"
```

Example output:

```text
Enter your name:
Vignesh
Welcome, Vignesh!
```

You can use `-p` to display a prompt directly.

```bash
read -p "Enter your name: " name
echo "Welcome, $name!"
```

## 3. Environment Variables and Local Variables

Bash variables can be used within the current shell or made available to child processes.

### Shell Variables

A normal variable is available in the current shell.

```bash
app_name="MyApplication"

echo "$app_name"
```

It is not automatically available to separately started child processes.

### Environment Variables

An environment variable is made available to child processes.

Use `export` to create or export an environment variable.

```bash
export APP_ENV="production"
```

Check its value:

```bash
echo "$APP_ENV"
```

You can also declare and export a variable in one command:

```bash
export APP_NAME="DevOpsApp"
```

To see an environment variable:

```bash
printenv APP_NAME
```

Example output:

```text
DevOpsApp
```

### Temporary Environment Variables

You can provide an environment variable to a single command without permanently exporting it in the current shell.

```bash
APP_ENV=testing bash -c 'echo "$APP_ENV"'
```

Output:

```text
testing
```

This is useful when running applications with different configurations.

## 4. Read-Only and Unset Variables

Bash provides commands to protect or remove variables.

### Read-Only Variables

Use `readonly` to prevent a variable from being changed or unset.

```bash
readonly APP_NAME="DevOpsApp"

echo "$APP_NAME"
```

Trying to change it:

```bash
APP_NAME="NewApp"
```

Bash reports an error because the variable is read-only.

### Unset Variables

Use `unset` to remove a variable.

```bash
username="Vignesh"

echo "$username"

unset username

echo "$username"
```

After `unset`, the variable no longer has a value.

**Note:** A read-only variable cannot be removed using `unset`.

## 5. Working with Arrays

An **array** is a variable that stores multiple values under one name.

Instead of creating separate variables for every item, we can store them together in an array.

Example:

```bash
servers=("web01" "web02" "db01")
```

Here, `servers` contains three values.

### Accessing Array Elements

Array indexes in Bash start from `0`.

```bash
echo "${servers[0]}"
echo "${servers[1]}"
echo "${servers[2]}"
```

Output:

```text
web01
web02
db01
```

### Accessing All Elements

Use `[@]` to access all array elements.

```bash
echo "${servers[@]}"
```

Output:

```text
web01 web02 db01
```

Use quotes around the expansion when you want each array element to remain a separate argument:

```bash
printf '%s\n' "${servers[@]}"
```

Output:

```text
web01
web02
db01
```

### Adding Elements

You can add new values to an existing array.

```bash
servers+=("app01")

printf '%s\n' "${servers[@]}"
```

Output:

```text
web01
web02
db01
app01
```

### Accessing Array Length

Use `${#array[@]}` to find the number of elements.

```bash
echo "${#servers[@]}"
```

Output:

```text
4
```

### Accessing Array Indexes

Use `${!array[@]}` to display the indexes currently present in an array.

```bash
echo "${!servers[@]}"
```

Output:

```text
0 1 2 3
```

### Removing an Array Element

Use `unset` with the array index.

```bash
unset 'servers[1]'
```

This removes the element at index `1`.

It does not automatically rearrange the remaining indexes.

## 6. Conditional Statements – if, elif & else

Conditional statements allow a script to make decisions based on whether a condition is true or false.

For example:

- Check whether a file exists.
- Check whether a service is running.
- Check whether a user has permission.
- Check whether a disk usage value exceeds a limit.

### if Statement

The `if` statement executes commands when a condition is true.

Syntax:

```bash
if [ condition ]; then
    # Commands
fi
```

Example:

```bash
#!/bin/bash

age=25

if [ "$age" -ge 18 ]; then
    echo "Eligible to vote"
fi
```

Output:

```text
Eligible to vote
```

### if-else Statement

Use `else` when you want to execute another set of commands if the condition is false.

```bash
#!/bin/bash

age=16

if [ "$age" -ge 18 ]; then
    echo "Eligible to vote"
else
    echo "Not eligible to vote"
fi
```

Output:

```text
Not eligible to vote
```

### if-elif-else Statement

Use `elif` to check multiple conditions.

```bash
#!/bin/bash

marks=75

if [ "$marks" -ge 90 ]; then
    echo "Grade A"
elif [ "$marks" -ge 70 ]; then
    echo "Grade B"
elif [ "$marks" -ge 50 ]; then
    echo "Grade C"
else
    echo "Fail"
fi
```

Output:

```text
Grade B
```

Bash checks the conditions from top to bottom and executes the first matching block.

## 7. Comparison Operators

Comparison operators are used to compare values inside conditions.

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

cpu_usage=85

if [ "$cpu_usage" -gt 80 ]; then
    echo "High CPU usage detected"
else
    echo "CPU usage is normal"
fi
```

Output:

```text
High CPU usage detected
```

### String Comparison Operators

| Operator | Meaning |
|---|---|
| `=` | Strings are equal |
| `!=` | Strings are not equal |
| `-z` | String is empty |
| `-n` | String is not empty |

Example:

```bash
#!/bin/bash

environment="production"

if [ "$environment" = "production" ]; then
    echo "Production environment"
fi
```

Output:

```text
Production environment
```

Checking whether a string is empty:

```bash
username=""

if [ -z "$username" ]; then
    echo "Username is empty"
fi
```

Output:

```text
Username is empty
```

### File Test Operators

Bash also provides operators to check files and directories.

| Operator | Meaning |
|---|---|
| `-e` | File or path exists |
| `-f` | Regular file exists |
| `-d` | Directory exists |
| `-r` | Read permission is available |
| `-w` | Write permission is available |
| `-x` | Execute permission is available |
| `-s` | File exists and is not empty |

Example:

```bash
#!/bin/bash

file="application.log"

if [ -f "$file" ]; then
    echo "Log file exists"
else
    echo "Log file not found"
fi
```

These checks are useful when writing backup and monitoring scripts.

## 8. Logical Operators

Logical operators allow us to combine multiple conditions.

### AND Operator (`&&`)

Both conditions must be true.

```bash
#!/bin/bash

age=25
has_id="yes"

if [ "$age" -ge 18 ] && [ "$has_id" = "yes" ]; then
    echo "Access allowed"
else
    echo "Access denied"
fi
```

Output:

```text
Access allowed
```

### OR Operator (`||`)

At least one condition must be true.

```bash
#!/bin/bash

day="Sunday"

if [ "$day" = "Saturday" ] || [ "$day" = "Sunday" ]; then
    echo "Weekend"
else
    echo "Working day"
fi
```

Output:

```text
Weekend
```

### NOT Operator (`!`)

The NOT operator reverses a condition.

```bash
#!/bin/bash

file="missing.txt"

if [ ! -f "$file" ]; then
    echo "File does not exist"
fi
```

Output:

```text
File does not exist
```

## 9. Case Statements

A `case` statement is useful when a script needs to select one option from multiple possible values.

It can make scripts easier to read than writing many `if-elif` conditions.

Syntax:

```bash
case "$variable" in
    pattern1)
        commands
        ;;
    pattern2)
        commands
        ;;
    *)
        default_commands
        ;;
esac
```

Example:

```bash
#!/bin/bash

read -p "Enter an environment: " environment

case "$environment" in
    development)
        echo "Development environment selected"
        ;;
    testing)
        echo "Testing environment selected"
        ;;
    production)
        echo "Production environment selected"
        ;;
    *)
        echo "Invalid environment"
        ;;
esac
```

Example output:

```text
Enter an environment: production
Production environment selected
```

Here:

- `case` starts the selection.
- Each pattern checks a possible value.
- `;;` ends a matching case.
- `*` matches any other value.
- `esac` ends the case statement.

## 10. For Loops

A **for loop** repeats a set of commands for each item in a list.

It is useful when performing the same operation on multiple files, servers, or values.

### Basic For Loop

```bash
#!/bin/bash

for name in Vignesh Arun Kumar
do
    echo "Welcome $name"
done
```

Output:

```text
Welcome Vignesh
Welcome Arun
Welcome Kumar
```

### Loop Through an Array

```bash
#!/bin/bash

servers=("web01" "web02" "db01")

for server in "${servers[@]}"
do
    echo "Checking server: $server"
done
```

Output:

```text
Checking server: web01
Checking server: web02
Checking server: db01
```

### Numeric For Loop

You can use a numeric range to repeat commands a specific number of times.

```bash
#!/bin/bash

for number in {1..5}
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

### Practical Example: Check Multiple Directories

```bash
#!/bin/bash

directories=("logs" "backup" "scripts")

for directory in "${directories[@]}"
do
    if [ -d "$directory" ]; then
        echo "$directory exists"
    else
        echo "$directory does not exist"
    fi
done
```

This script checks whether each directory exists.

## 11. While and Until Loops

Bash provides `while` and `until` loops for repeating commands based on conditions.

### While Loop

A `while` loop continues executing as long as its condition is true.

Example:

```bash
#!/bin/bash

count=1

while [ "$count" -le 5 ]
do
    echo "Count: $count"
    count=$((count + 1))
done
```

Output:

```text
Count: 1
Count: 2
Count: 3
Count: 4
Count: 5
```

Here:

- `count=1` initializes the variable.
- `-le 5` checks whether the value is less than or equal to 5.
- `count=$((count + 1))` increases the value by one.

### Until Loop

An `until` loop continues executing as long as its condition is false.

It stops when the condition becomes true.

Example:

```bash
#!/bin/bash

count=1

until [ "$count" -gt 5 ]
do
    echo "Count: $count"
    count=$((count + 1))
done
```

Output:

```text
Count: 1
Count: 2
Count: 3
Count: 4
Count: 5
```

### While vs Until

| While | Until |
|---|---|
| Runs while the condition is true. | Runs while the condition is false. |
| Stops when the condition becomes false. | Stops when the condition becomes true. |
| Useful for repeating while a requirement is satisfied. | Useful for waiting until a requirement is satisfied. |

## 12. Break and Continue

Bash provides `break` and `continue` to control loop execution.

### Break

The `break` statement immediately exits the current loop.

Example:

```bash
#!/bin/bash

for number in {1..5}
do
    if [ "$number" -eq 3 ]; then
        break
    fi

    echo "$number"
done
```

Output:

```text
1
2
```

When the value becomes `3`, the loop stops.

### Continue

The `continue` statement skips the current iteration and moves to the next iteration.

Example:

```bash
#!/bin/bash

for number in {1..5}
do
    if [ "$number" -eq 3 ]; then
        continue
    fi

    echo "$number"
done
```

Output:

```text
1
2
4
5
```

When the value becomes `3`, that iteration is skipped.

### Break vs Continue

| Break | Continue |
|---|---|
| Stops the loop completely. | Skips only the current iteration. |
| Control moves outside the loop. | Control moves to the next iteration. |

## 13. Practical Example: Server Status Checker

Let's combine variables, arrays, conditions, and loops in one practical script.

The following example checks whether multiple server addresses respond to a network ping.

```bash
#!/bin/bash

servers=("127.0.0.1" "192.168.1.10" "192.168.1.20")

for server in "${servers[@]}"
do
    echo "Checking server: $server"

    if ping -c 1 -W 2 "$server" > /dev/null 2>&1; then
        echo "Status: Reachable"
    else
        echo "Status: Not reachable"
    fi

    echo "----------------------"
done
```

Example output:

```text
Checking server: 127.0.0.1
Status: Reachable
----------------------
Checking server: 192.168.1.10
Status: Not reachable
----------------------
Checking server: 192.168.1.20
Status: Not reachable
----------------------
```

The output depends on the actual network and server availability.

### Understanding the Script

- `servers` stores multiple IP addresses.
- `for` loops through each address.
- `ping` sends a network request to check reachability.
- `-c 1` sends one packet.
- `-W 2` sets a two-second timeout for the reply on Linux.
- `if` checks whether the command succeeds.
- `> /dev/null 2>&1` suppresses normal output and error output.
- The script displays the result for each address.

**Important:** A failed ping does not always mean a server is down. Firewalls may block ICMP traffic, so this is only a basic reachability check.

## Key Takeaways

- Variables store information that scripts can reuse.
- `export` makes variables available to child processes.
- Arrays store multiple values under one variable name.
- `if`, `elif`, and `else` help scripts make decisions.
- `case` handles multiple possible values.
- Comparison and logical operators evaluate conditions.
- `for`, `while`, and `until` repeat commands.
- `break` exits a loop, while `continue` skips the current iteration.
- Combining these concepts helps build useful automation scripts.
