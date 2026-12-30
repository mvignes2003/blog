---
layout: post
title: "Python Installation and Syntax"
date: 2026-12-29 10:00:00 +0000
categories: [DevOps, Bash & Python Scripting]
tags: [python, installation, syntax]
mermaid: true
---

## 1. Introduction to Python

Python is a popular, high-level programming language used to build applications, automate tasks, process data, and manage systems.

A programming language allows us to give instructions to a computer. Python makes this easier because its syntax is simple and readable.

For example, displaying a message in Python requires only one line:

```python
print("Hello, World!")
```

Output:

```text
Hello, World!
```

Python is commonly used in:

- Web application development
- Automation and scripting
- Data analysis
- Artificial Intelligence
- Cloud automation
- DevOps engineering

## 2. Why Python Is Used in DevOps

DevOps engineers work with servers, applications, cloud platforms, and deployment processes.

Many repetitive tasks can be automated using Python.

Some common examples include:

- Checking server health.
- Monitoring CPU and memory usage.
- Managing files and directories.
- Working with cloud services.
- Communicating with APIs.
- Automating application deployment tasks.
- Processing application and system logs.

For example, imagine checking the availability of multiple servers every day.

Instead of checking each server manually, we can write a Python script to perform these checks automatically.

Python helps reduce repetitive work and makes automation easier.

## 3. Python Features and Advantages

Python provides several useful features.

### Simple and Readable

Python code is easy to read and understand compared to many other programming languages.

```python
name = "Vignesh"
print(name)
```

### Cross-Platform

Python works on different operating systems, including:

- Linux
- Windows
- macOS

### Large Library Support

Python provides built-in modules and thousands of external packages.

A module is a collection of reusable Python code that provides specific functionality.

For example:

- `os` – Interacting with the operating system.
- `json` – Working with JSON data.
- `subprocess` – Running system commands.
- `requests` – Sending HTTP requests.

### Open Source

Python is free to use, and its source code is publicly available.

### Automation Support

Python can automate repetitive tasks such as file management, server checks, and cloud operations.

## 4. Installing Python on Ubuntu Linux

Most modern Ubuntu installations include Python 3.

First, update the package information:

```bash
sudo apt update
```

Install Python 3:

```bash
sudo apt install python3 -y
```

Install pip, the Python package installer:

```bash
sudo apt install python3-pip -y
```

Install the virtual environment support package:

```bash
sudo apt install python3-venv -y
```

These packages provide the tools needed to run Python programs and manage external packages.

## 5. Checking Python Version

After installation, check the installed Python version.

```bash
python3 --version
```

Example output:

```text
Python 3.12.3
```

The exact version depends on your Ubuntu release and installed packages.

You can also check the location of the Python executable:

```bash
command -v python3
```

Example output:

```text
/usr/bin/python3
```

**Note:** On Linux, use `python3` to run Python 3 programs. The `python` command may not be configured on every system.

## 6. Python Interpreter and Interactive Mode

A Python interpreter is a program that reads and executes Python code.

Python provides an interactive mode where we can enter commands directly in the terminal.

Start interactive mode:

```bash
python3
```

Example:

```text
Python 3.12.3
>>>
```

The `>>>` symbol is called the Python prompt.

Now enter:

```python
print("Welcome to Python")
```

Output:

```text
Welcome to Python
```

You can perform calculations directly:

```python
10 + 20
```

Output:

```text
30
```

To exit interactive mode:

```python
exit()
```

Or press `Ctrl + D` on Linux.

Interactive mode is useful for testing small Python statements without creating a file.

## 7. Creating Your First Python Program

Now let's create a Python file and execute it.

First, create a directory for Python learning:

```bash
mkdir python-learning
cd python-learning
```

Create a Python file:

```bash
nano hello.py
```

Add the following code:

```python
print("Hello, World!")
print("Welcome to Python Programming")
print("Learning Python for DevOps")
```

Save the file and exit the editor.

Run the program:

```bash
python3 hello.py
```

Output:

```text
Hello, World!
Welcome to Python Programming
Learning Python for DevOps
```

A Python source file normally uses the `.py` extension.

Unlike Bash scripts, you do not need to add a shebang or execute permission when running a Python file through `python3`.

## 8. Running Python Files from the Terminal

Python files can be executed using the Python interpreter.

For example:

```bash
python3 hello.py
```

You can also execute a Python file directly using a shebang.

A shebang tells Linux which interpreter should execute the file.

Create another file:

```bash
nano system_info.py
```

Add:

```python
#!/usr/bin/env python3

print("System Information")
print("Python script executed successfully")
```

Save the file.

Give execute permission:

```bash
chmod +x system_info.py
```

Run it directly:

```bash
./system_info.py
```

Output:

```text
System Information
Python script executed successfully
```

Here:

- `#!/usr/bin/env python3` identifies the Python interpreter.
- `chmod +x` gives execute permission.
- `./system_info.py` executes the script from the current directory.

Both methods are valid:

```bash
python3 system_info.py
```

```bash
./system_info.py
```

## 9. Understanding Python Syntax and Indentation

Syntax refers to the rules used to write instructions in a programming language.

Python has a simple syntax, but indentation is very important.

Indentation means adding spaces at the beginning of a line to define a block of code.

For example:

```python
if 10 > 5:
    print("10 is greater than 5")
```

Output:

```text
10 is greater than 5
```

The `print()` statement is indented because it belongs to the `if` block.

### Incorrect Indentation

```python
if 10 > 5:
print("10 is greater than 5")
```

This produces an error:

```text
IndentationError: expected an indented block
```

### Important Indentation Rules

- Use four spaces for each indentation level.
- Keep indentation consistent.
- Indented statements belong to the same code block.
- Avoid mixing tabs and spaces.

Example with multiple levels:

```python
server_status = "running"

if server_status == "running":
    print("Server is active")

    if server_status:
        print("Application can be checked")
```

Output:

```text
Server is active
Application can be checked
```

Indentation helps Python understand how statements are grouped.

## 10. Comments in Python

Comments are notes written inside the source code to explain what the code does.

Python ignores comments during normal execution.

A single-line comment starts with `#`.

Example:

```python
# Display a welcome message
print("Welcome to Python")
```

Output:

```text
Welcome to Python
```

Comments can also explain a particular operation:

```python
# Check server information
print("Checking server...")
```

### Multi-line Explanations

Python does not have a dedicated multi-line comment symbol.

You can write multiple comment lines using `#`:

```python
# This program is used to
# display basic server information
# during the learning process

print("Server information")
```

Triple-quoted strings are also used for documentation strings, called docstrings, when placed in suitable positions such as the beginning of a module or function.

## 11. Using the print() Function

The `print()` function displays information on the screen.

It is one of the most commonly used functions in Python.

### Printing Text

```python
print("Hello Python")
```

Output:

```text
Hello Python
```

### Printing Numbers

```python
print(100)
print(25.5)
```

Output:

```text
100
25.5
```

### Printing Multiple Values

```python
name = "Vignesh"
role = "Software Developer"

print(name, role)
```

Output:

```text
Vignesh Software Developer
```

### Using Separators

The `sep` parameter controls how multiple values are separated.

```python
print("Linux", "Python", "DevOps", sep=" | ")
```

Output:

```text
Linux | Python | DevOps
```

### Using End

By default, `print()` adds a new line after displaying output.

The `end` parameter changes this behavior.

```python
print("Hello", end=" ")
print("World")
```

Output:

```text
Hello World
```

These options are useful when formatting script output.

## 12. Understanding Basic Input with input()

The `input()` function allows a Python program to receive information from the user.

Example:

```python
name = input("Enter your name: ")

print("Welcome", name)
```

Example output:

```text
Enter your name: Vignesh
Welcome Vignesh
```

Here:

- `input()` waits for the user to enter information.
- The entered value is stored in the `name` variable.
- `print()` displays the value.

### Important: input() Returns a String

Even when the user enters a number, `input()` returns it as text.

Example:

```python
age = input("Enter your age: ")

print(type(age))
```

Output:

```text
Enter your age: 23
<class 'str'>
```

To work with the value as an integer, use `int()`:

```python
age = int(input("Enter your age: "))

print("Your age is", age)
```

Example output:

```text
Enter your age: 23
Your age is 23
```

If the entered value cannot be converted into an integer, Python raises a `ValueError`. We will learn how to handle such errors in later topics.

## 13. Python Keywords and Identifiers

### Keywords

Keywords are reserved words that have special meanings in Python.

They are part of the Python language and cannot be used as ordinary variable names.

Some common Python keywords are:

| Keyword | Purpose |
|---|---|
| `if` | Conditional statements |
| `else` | Alternative condition |
| `for` | Looping |
| `while` | Repeated execution |
| `def` | Define a function |
| `class` | Define a class |
| `return` | Return a value |
| `import` | Import a module |
| `True` | Boolean true value |
| `False` | Boolean false value |
| `None` | Represents no value |

You can view Python keywords using:

```python
import keyword

print(keyword.kwlist)
```

### Identifiers

Identifiers are names given to variables, functions, classes, and other objects.

Examples:

```python
server_name = "ubuntu-server"
server_ip = "192.168.1.10"

print(server_name)
print(server_ip)
```

### Identifier Naming Rules

1. An identifier can contain letters, numbers, and underscores.
2. It cannot start with a number.
3. It cannot contain spaces.
4. It cannot be a Python keyword.
5. Python identifiers are case-sensitive.

Valid identifiers:

```python
server_name = "ubuntu"
server1 = "web-server"
_server_status = "running"
```

Invalid identifiers:

```python
# 1server = "ubuntu"
# server name = "ubuntu"
# class = "Python"
```

These examples are invalid because they break Python naming rules.

## 14. Common Python Syntax Errors

When writing Python programs, beginners may encounter errors.

Understanding common errors helps us identify and correct problems.

### SyntaxError

Occurs when Python code does not follow the language syntax.

Incorrect:

```python
print("Hello World"
```

Error:

```text
SyntaxError: '(' was never closed
```

Correct:

```python
print("Hello World")
```

### IndentationError

Occurs when code blocks are not indented correctly.

Incorrect:

```python
if True:
print("Python")
```

Correct:

```python
if True:
    print("Python")
```

### NameError

Occurs when using a variable that has not been defined.

Incorrect:

```python
print(server_name)
```

If `server_name` has not been defined, Python raises a `NameError`.

Correct:

```python
server_name = "ubuntu"
print(server_name)
```

### TypeError

Occurs when an operation is not supported between the given types.

Example:

```python
age = 23

print("Age: " + age)
```

This produces a `TypeError` because Python cannot directly combine a string and an integer using `+`.

Correct:

```python
age = 23

print("Age:", age)
```

Or:

```python
print("Age: " + str(age))
```

## 15. Practical Example: Creating a Simple System Information Script

Now let's combine what we learned to create a basic system information script.

The script will:

- Display a heading.
- Accept the server name from the user.
- Display the operating system information.
- Display the Python version.

Create a file:

```bash
nano system_information.py
```

Add the following code:

```python
#!/usr/bin/env python3

import platform
import sys

print("================================")
print("       SYSTEM INFORMATION")
print("================================")

server_name = input("Enter server name: ")

print("\nServer Name:", server_name)
print("Operating System:", platform.system())
print("OS Release:", platform.release())
print("Machine Architecture:", platform.machine())
print("Python Version:", sys.version.split()[0])

print("================================")
print("System information collected")
```

Run the script:

```bash
python3 system_information.py
```

Example output:

```text
================================
       SYSTEM INFORMATION
================================
Enter server name: ubuntu-server

Server Name: ubuntu-server
Operating System: Linux
OS Release: 6.8.0
Machine Architecture: x86_64
Python Version: 3.12.3
================================
System information collected
```

The exact output depends on the operating system and installed Python version.

### Understanding the Modules Used

This program uses two built-in Python modules.

**platform**

The `platform` module provides information about the operating system and hardware platform.

Examples:

- `platform.system()` – Operating system name.
- `platform.release()` – Operating system release.
- `platform.machine()` – Machine architecture.

**sys**

The `sys` module provides access to information about the Python interpreter and its environment.

Here, `sys.version` provides the Python version information.

This example demonstrates how Python can collect basic information from a Linux system.

## Key Takeaways

- Python is a popular programming language used for automation and DevOps tasks.
- Install and run Python 3 on Ubuntu Linux.
- Understand the Python interpreter and interactive mode.
- Create and execute Python scripts from the terminal.
- Follow Python syntax and indentation rules.
- Use comments, `print()`, and `input()` in Python programs.
- Understand Python keywords and identifiers.
- Identify common Python errors such as SyntaxError, IndentationError, NameError, and TypeError.
- Create a basic system information script using Python modules.
