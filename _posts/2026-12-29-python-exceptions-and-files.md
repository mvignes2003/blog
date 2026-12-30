---
layout: post
title: "Exceptions and File Handling"
date: 2026-12-29 10:25:00 +0000
categories: [DevOps, Bash & Python Scripting]
tags: [python, exceptions, files]
mermaid: true
---

## 1. Introduction to Exceptions

While running a Python program, different problems can occur.

For example:

- A file may not exist.
- A user may enter invalid data.
- A program may try to divide a number by zero.
- A program may not have permission to access a file.
- A network request may fail.

These problems can interrupt normal program execution.

An **exception** is an error event that occurs while a Python program is running.

Python provides exception handling to detect and manage these problems without allowing the program to stop unexpectedly.

### Example Without Exception Handling

```python
number = 10
result = number / 0

print("Program completed")
```

Output:

```text
ZeroDivisionError: division by zero
```

The program stops when it encounters the division error. The final `print()` statement is not executed.

Exception handling helps us manage such situations.

## 2. Common Python Exceptions

Python provides several built-in exception types.

Some commonly used exceptions are:

| Exception | When It Occurs |
|---|---|
| `ZeroDivisionError` | Dividing a number by zero |
| `NameError` | Using an undefined variable |
| `TypeError` | Using an operation with an incompatible data type |
| `ValueError` | Providing a value of the wrong format |
| `IndexError` | Accessing an invalid list index |
| `KeyError` | Accessing a dictionary key that does not exist |
| `FileNotFoundError` | Trying to open a file that does not exist |
| `PermissionError` | Trying to access a file without sufficient permission |
| `ModuleNotFoundError` | Importing a module that cannot be found |

### Example: ZeroDivisionError

```python
a = 10
b = 0

result = a / b
```

Output:

```text
ZeroDivisionError: division by zero
```

### Example: ValueError

```python
age = int("hello")
```

Output:

```text
ValueError: invalid literal for int() with base 10: 'hello'
```

Python cannot convert the text `"hello"` into an integer.

### Example: IndexError

```python
servers = ["web01", "db01"]

print(servers[5])
```

Output:

```text
IndexError: list index out of range
```

The list contains only two elements, so index `5` does not exist.

Understanding common exceptions helps us identify problems and handle them correctly.

## 3. Understanding try and except

Python provides `try` and `except` blocks to handle exceptions.

- `try` contains code that may produce an exception.
- `except` contains code that runs when a matching exception occurs.

### Syntax

```python
try:
    # Code that may produce an error

except ExceptionType:
    # Handle the error
```

### Example: Handling Division Error

```python
try:
    number = 10
    result = number / 0

    print("Result:", result)

except ZeroDivisionError:
    print("Error: Cannot divide by zero")
```

Output:

```text
Error: Cannot divide by zero
```

The program handles the exception and continues executing after the `try-except` block.

### Example: Handling User Input

```python
try:
    number = int(input("Enter a number: "))

    print("Number:", number)

except ValueError:
    print("Error: Please enter a valid integer")
```

Example output for invalid input:

```text
Enter a number: hello
Error: Please enter a valid integer
```

The `ValueError` is handled instead of allowing the program to terminate with an unhandled exception.

## 4. Handling Multiple Exceptions

A program may produce different types of exceptions.

We can use multiple `except` blocks to handle each exception separately.

### Example

```python
try:
    number = int(input("Enter a number: "))

    result = 100 / number

    print("Result:", result)

except ValueError:
    print("Error: Please enter a valid number")

except ZeroDivisionError:
    print("Error: Number cannot be zero")
```

Example 1:

```text
Enter a number: hello
Error: Please enter a valid number
```

Example 2:

```text
Enter a number: 0
Error: Number cannot be zero
```

Each exception has its own handling block.

### Using a Common Exception Handler

Sometimes we may want to handle several related exceptions in the same block.

```python
try:
    number = int(input("Enter a number: "))

    result = 100 / number

    print("Result:", result)

except (ValueError, ZeroDivisionError) as error:
    print("Operation failed:", error)
```

Here:

- `ValueError` handles invalid number input.
- `ZeroDivisionError` handles division by zero.
- `as error` stores the exception object so we can inspect its message.

**Best Practice:** Handle specific exceptions whenever possible. Avoid catching every exception without understanding what went wrong.

## 5. Using else and finally

Python provides two additional blocks for exception handling: `else` and `finally`.

### else Block

The `else` block executes only when no exception occurs in the `try` block.

```python
try:
    number = int(input("Enter a number: "))

except ValueError:
    print("Invalid input")

else:
    print("You entered:", number)
```

Example output:

```text
Enter a number: 25
You entered: 25
```

If the input is invalid, the `except` block runs and the `else` block is skipped.

### finally Block

The `finally` block executes whether an exception occurs or not.

It is commonly used for cleanup operations.

```python
try:
    file = open("server.log", "r")

    print(file.read())

except FileNotFoundError:
    print("Log file not found")

finally:
    print("File operation completed")
```

The final message is printed whether the file is available or not.

### Understanding the Execution Flow

```mermaid
flowchart TD
    A["Start"] --> B["Execute try block"]
    B --> C{"Exception Occurred?"}
    C -->|Yes| D["Execute matching except block"]
    C -->|No| E["Execute else block"]
    D --> F["Execute finally block"]
    E --> F
    F --> G["Continue Program"]
```

**Important:** A `finally` block is normally used for cleanup, such as closing resources. Python's `with` statement is often a safer and simpler way to manage files.

## 6. Raising Exceptions Using raise

Sometimes we need to generate an exception manually when a particular condition is not satisfied.

Python provides the `raise` keyword for this purpose.

### Syntax

```python
raise ExceptionType("Error message")
```

### Example: Invalid Server Port

```python
port = 70000

if port < 1 or port > 65535:
    raise ValueError("Invalid port number")

print("Port is valid")
```

Output:

```text
ValueError: Invalid port number
```

Valid TCP and UDP port numbers range from 1 to 65535 for ordinary service ports. Port 0 has special uses and is not a normal service port.

### Handling a Raised Exception

We can also catch an exception that we raise ourselves.

```python
try:
    port = 70000

    if port < 1 or port > 65535:
        raise ValueError("Invalid port number")

    print("Port is valid")

except ValueError as error:
    print("Error:", error)
```

Output:

```text
Error: Invalid port number
```

The `raise` keyword is useful when we want to stop an operation because the input or application state is invalid.

## 7. Creating Custom Exceptions

Python allows us to create our own exception types.

Custom exceptions are useful when built-in exceptions do not clearly describe an application-specific problem.

We create a custom exception by defining a class that inherits from `Exception`.

### Example: Server Connection Error

```python
class ServerConnectionError(Exception):
    pass


def connect_server(server_status):
    if server_status != "running":
        raise ServerConnectionError("Server is not available")

    print("Connected to server")


try:
    connect_server("stopped")

except ServerConnectionError as error:
    print("Connection Error:", error)
```

Output:

```text
Connection Error: Server is not available
```

Here:

- `ServerConnectionError` is a custom exception.
- It inherits from Python's built-in `Exception` class.
- `raise` generates the custom exception.
- `except` handles it.

Custom exceptions make application errors easier to understand and manage.

## 8. Introduction to File Handling

File handling means creating, reading, writing, and managing files using a programming language.

In DevOps, files are important because applications and servers use them to store information.

For example:

- Application logs.
- Server configuration files.
- Backup files.
- Deployment configuration.
- Monitoring reports.
- Automation output.

Python provides built-in functions to work with files.

### Common File Operations

| Operation | Purpose |
|---|---|
| Create | Create a new file |
| Read | Retrieve file contents |
| Write | Add or replace file contents |
| Append | Add new content without replacing existing content |
| Close | Release the file resource |

Python uses the built-in `open()` function to open files.

## 9. Opening and Closing Files

The `open()` function is used to open a file.

### Syntax

```python
file = open("filename", "mode")
```

The first argument specifies the file path, and the second argument specifies the mode.

### Common File Modes

| Mode | Purpose |
|---|---|
| `r` | Read an existing file |
| `w` | Write to a file; replaces existing content |
| `a` | Append content to a file |
| `x` | Create a new file; fails if it already exists |
| `r+` | Read and write an existing file |

### Example: Opening a File

Create a file named `server.log`:

```text
Server started
Application running
Health check completed
```

Now read the file:

```python
file = open("server.log", "r")

content = file.read()

print(content)

file.close()
```

Output:

```text
Server started
Application running
Health check completed
```

Here:

- `open()` opens the file.
- `read()` retrieves its contents.
- `close()` closes the file.

### Why Should We Close Files?

When a file is opened, the operating system allocates resources to access it.

Closing the file releases those resources.

If files are not closed properly, it may cause resource management problems, especially when an application handles many files.

The `with` statement provides a safer approach, which we will see later.

## 10. Reading Files Using read(), readline() & readlines()

Python provides different methods to read file contents.

### 1. read()

The `read()` method reads the file contents as a single string.

```python
with open("server.log", "r") as file:
    content = file.read()

    print(content)
```

Output:

```text
Server started
Application running
Health check completed
```

This is useful when the entire file is reasonably small.

### 2. readline()

The `readline()` method reads one line at a time.

```python
with open("server.log", "r") as file:
    first_line = file.readline()

    print(first_line)
```

Output:

```text
Server started
```

We can call `readline()` again to read the next line.

### 3. readlines()

The `readlines()` method reads all lines and returns them as a list of strings.

```python
with open("server.log", "r") as file:
    lines = file.readlines()

    print(lines)
```

Output:

```text
['Server started\n', 'Application running\n', 'Health check completed\n']
```

The `\n` character represents a newline.

### Difference Between Reading Methods

| Method | Result |
|---|---|
| `read()` | Entire file as a string |
| `readline()` | One line as a string |
| `readlines()` | All lines as a list |

### Reading a Large Log File

For large log files, reading the entire file into memory may consume unnecessary RAM.

Instead, we can process the file one line at a time.

```python
with open("server.log", "r") as file:
    for line in file:
        print(line.strip())
```

Output:

```text
Server started
Application running
Health check completed
```

This approach is useful when processing large server log files.

## 11. Writing and Appending Files

Python allows us to write new content and append additional content to files.

### Writing to a File

The `w` mode creates a file if it does not exist.

If the file already exists, its previous content is replaced.

```python
with open("report.txt", "w") as file:
    file.write("Server Status: Running\n")
    file.write("Application Status: Healthy\n")
```

The file will contain:

```text
Server Status: Running
Application Status: Healthy
```

**Important:** Using `w` mode on an existing file removes its previous contents before writing the new content.

### Appending to a File

The `a` mode adds content at the end of an existing file.

It creates the file if it does not exist.

```python
with open("report.txt", "a") as file:
    file.write("Backup Status: Completed\n")
```

Now the file contains:

```text
Server Status: Running
Application Status: Healthy
Backup Status: Completed
```

### Creating a New File Using x Mode

The `x` mode creates a new file.

If a file with the same name already exists, Python raises a `FileExistsError`.

```python
with open("deployment.txt", "x") as file:
    file.write("Deployment started\n")
```

This is useful when we want to avoid accidentally replacing an existing file.

## 12. Using with Statement

The `with` statement is commonly used when working with files.

It automatically closes the file when the block finishes, even if an exception occurs.

### Without with

```python
file = open("server.log", "r")

content = file.read()

print(content)

file.close()
```

We must remember to close the file manually.

### With with

```python
with open("server.log", "r") as file:
    content = file.read()

    print(content)
```

Python automatically closes the file after leaving the `with` block.

### Benefits of with

- Automatically manages file closing.
- Reduces the chance of leaving files open.
- Makes code cleaner.
- Helps manage resources safely.

**Best Practice:** Prefer the `with` statement when working with files instead of manually opening and closing them.

## 13. Working with File Paths

When working with server files, we often need to access files inside different directories.

Python provides the `pathlib` module to work with file paths.

It offers a convenient, object-oriented way to handle paths across operating systems.

### Example: Checking Whether a File Exists

```python
from pathlib import Path

log_file = Path("server.log")

if log_file.exists():
    print("Log file exists")
else:
    print("Log file not found")
```

Example output:

```text
Log file exists
```

The output depends on whether the file exists in the current working directory.

### Getting the Current Working Directory

```python
from pathlib import Path

current_directory = Path.cwd()

print("Current Directory:", current_directory)
```

Example output:

```text
Current Directory: /home/user/devops-monitor
```

### Creating a Directory

```python
from pathlib import Path

log_directory = Path("logs")

log_directory.mkdir(exist_ok=True)

print("Log directory is ready")
```

The `exist_ok=True` option prevents an error if the directory already exists.

### Creating a File Path

```python
from pathlib import Path

log_directory = Path("logs")

log_file = log_directory / "application.log"

print(log_file)
```

Output:

```text
logs/application.log
```

The `/` operator combines path components using the appropriate separator for the operating system.

### Listing Files in a Directory

```python
from pathlib import Path

log_directory = Path("logs")

for file in log_directory.iterdir():
    print(file.name)
```

This displays the names of entries inside the `logs` directory.

The `pathlib` module makes file and directory operations easier to manage.

## 14. Handling File-Related Errors

File operations can fail for several reasons.

For example:

- The requested file does not exist.
- The program does not have permission to read a file.
- The file path is invalid.
- A file cannot be created because the destination already exists.

We can handle these problems using exception handling.

### Example: Handling FileNotFoundError

```python
try:
    with open("missing.log", "r") as file:
        content = file.read()

        print(content)

except FileNotFoundError:
    print("Error: Log file does not exist")
```

Output:

```text
Error: Log file does not exist
```

### Example: Handling PermissionError

```python
try:
    with open("/root/secure.log", "r") as file:
        content = file.read()

        print(content)

except PermissionError:
    print("Error: Permission denied")

except FileNotFoundError:
    print("Error: File not found")
```

If the file exists but the current user cannot read it, Python raises `PermissionError`.

The exact result depends on the file's existence and permissions.

### Example: Handling Multiple File Errors

```python
from pathlib import Path

log_file = Path("server.log")

try:
    with log_file.open("r") as file:
        content = file.read()

        print(content)

except FileNotFoundError:
    print("Error: Log file not found")

except PermissionError:
    print("Error: Cannot access the log file")

except OSError as error:
    print("File operation failed:", error)
```

Here, `OSError` handles other operating-system-related file errors that were not already handled by the more specific exception blocks.

**Best Practice:** Handle expected errors specifically and provide useful messages. Avoid hiding unexpected problems with empty exception blocks.

## 15. Practical Example: Reading Server Logs and Handling Errors

Now let's build a simple log monitoring program.

The program will:

- Read an application log file.
- Count error messages.
- Display error lines.
- Handle missing files.
- Generate a monitoring report.

### Step 1: Create the Project Structure

```text
log-monitor/
│
├── main.py
│
└── logs/
    └── application.log
```

Create the directories and file:

```bash
mkdir -p log-monitor/logs

cd log-monitor

touch main.py
touch logs/application.log
```

### Step 2: Add Sample Log Data

Open `logs/application.log` and add:

```text
2026-12-29 09:00:00 INFO Server started
2026-12-29 09:05:00 INFO Application running
2026-12-29 09:10:00 ERROR Database connection failed
2026-12-29 09:15:00 INFO Health check completed
2026-12-29 09:20:00 ERROR Payment service unavailable
2026-12-29 09:25:00 WARNING High memory usage
```

This is sample log data for our example.

### Step 3: Create the Python Program

Add the following code to `main.py`:

```python
from pathlib import Path


log_file = Path("logs/application.log")
report_file = Path("logs/monitoring-report.txt")


def analyze_logs(file_path):
    error_count = 0
    warning_count = 0
    error_lines = []

    try:
        with file_path.open("r") as file:

            for line in file:
                line = line.strip()

                if "ERROR" in line:
                    error_count += 1
                    error_lines.append(line)

                elif "WARNING" in line:
                    warning_count += 1

        return error_count, warning_count, error_lines

    except FileNotFoundError:
        print("Error: Application log file not found")
        return None

    except PermissionError:
        print("Error: Permission denied while reading log file")
        return None

    except OSError as error:
        print("Unable to read log file:", error)
        return None


def generate_report(error_count, warning_count, error_lines):

    with report_file.open("w") as file:
        file.write("SERVER LOG MONITORING REPORT\n")
        file.write("----------------------------\n")

        file.write(f"Total Errors: {error_count}\n")
        file.write(f"Total Warnings: {warning_count}\n")

        file.write("\nError Details:\n")

        for error in error_lines:
            file.write(error + "\n")


def main():

    print("Starting Log Monitoring")
    print("----------------------------")

    result = analyze_logs(log_file)

    if result is None:
        print("Monitoring stopped")
        return

    error_count, warning_count, error_lines = result

    print("Total Errors:", error_count)
    print("Total Warnings:", warning_count)

    generate_report(
        error_count,
        warning_count,
        error_lines
    )

    print("Monitoring report generated")
    print("Report Location:", report_file)


if __name__ == "__main__":
    main()
```

### Step 4: Run the Program

```bash
python3 main.py
```

Output:

```text
Starting Log Monitoring
----------------------------
Total Errors: 2
Total Warnings: 1
Monitoring report generated
Report Location: logs/monitoring-report.txt
```

### Step 5: Check the Generated Report

```bash
cat logs/monitoring-report.txt
```

Output:

```text
SERVER LOG MONITORING REPORT
----------------------------
Total Errors: 2
Total Warnings: 1

Error Details:
2026-12-29 09:10:00 ERROR Database connection failed
2026-12-29 09:20:00 ERROR Payment service unavailable
```

The program successfully reads the log file, counts error and warning messages, and generates a report.

### Understanding the Workflow

```mermaid
flowchart TD
    A["Start Log Monitoring"] --> B["Check Log File"]
    B --> C{"File Available?"}
    C -->|No| D["Handle File Error"]
    D --> E["Stop Monitoring"]
    C -->|Yes| F["Read Log File"]
    F --> G["Identify ERROR and WARNING"]
    G --> H["Count Messages"]
    H --> I["Generate Monitoring Report"]
    I --> J["Display Summary"]
    J --> K["Complete"]
```

### Important Notes

- This example processes a sample log file.
- It does not monitor a live server automatically.
- The program checks only the words `ERROR` and `WARNING`.
- A production log monitoring system may require timestamps, log rotation support, structured log parsing, and alerting.

## Key Takeaways

- Understand what exceptions are and why they occur.
- Identify common Python exceptions such as `ValueError`, `TypeError`, and `FileNotFoundError`.
- Handle errors using `try` and `except`.
- Use multiple exception handlers for different error types.
- Understand the purpose of `else` and `finally`.
- Raise exceptions manually using the `raise` keyword.
- Create custom exceptions for application-specific errors.
- Read, write, and append files using Python.
- Understand file modes such as `r`, `w`, `a`, and `x`.
- Read file contents using `read()`, `readline()`, and `readlines()`.
- Use the `with` statement to manage files safely.
- Work with file paths and directories using `pathlib`.
- Handle file-related errors such as missing files and permission issues.
- Build a basic log monitoring program using Python file handling and exception handling.

Exception handling and file handling are important for building reliable Python automation scripts. They help DevOps engineers process configuration files, analyze application logs, generate reports, and handle unexpected situations safely.
