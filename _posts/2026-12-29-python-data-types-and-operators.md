---
layout: post
title: "Variables, Data Types & Operators"
date: 2026-12-29 10:05:00 +0000
categories: [DevOps, Bash & Python Scripting]
tags: [python, variables, data-types]
mermaid: true
---

## 1. Understanding Variables in Python

A variable is a name used to store a value in a program.

Variables help us store and reuse information without writing the same values repeatedly.

For example, a DevOps script may need to store a server name, IP address, port number, or application status.

```python
server_name = "ubuntu-server"
server_port = 8080
```

Here:

- `server_name` stores the server name.
- `server_port` stores the port number.

We can access these values whenever needed.

```python
server_name = "ubuntu-server"
server_port = 8080

print(server_name)
print(server_port)
```

Output:

```text
ubuntu-server
8080
```

Python automatically identifies the data type based on the assigned value. We do not need to declare the variable type separately.

## 2. Variable Naming Rules

Python has specific rules for naming variables.

### Valid Variable Names

```python
server_name = "web-server"
server1 = "application-server"
_server_status = "running"
server_port = 8080
```

### Invalid Variable Names

```python
# 1server = "web-server"
# server name = "web-server"
# server-name = "web-server"
# class = "Python"
```

These names are invalid because:

- Variable names cannot start with a number.
- Spaces are not allowed.
- Hyphens are not allowed.
- Python keywords cannot be used as variable names.

### Python Naming Best Practices

Use meaningful names that explain the purpose of the variable.

Avoid:

```python
x = "ubuntu"
a = 8080
```

Prefer:

```python
server_name = "ubuntu"
server_port = 8080
```

Python commonly uses `snake_case` for variable names.

In `snake_case`, words are written in lowercase and separated using underscores.

## 3. Assigning Values to Variables

Python supports different ways to assign values.

### Single Variable Assignment

```python
server_name = "production-server"
```

### Multiple Variable Assignment

We can assign multiple values to multiple variables in one statement.

```python
server_name, server_ip, server_port = "web-server", "192.168.1.10", 8080

print(server_name)
print(server_ip)
print(server_port)
```

Output:

```text
web-server
192.168.1.10
8080
```

Each value is assigned to its corresponding variable.

### Assigning the Same Value to Multiple Variables

We can assign the same value to multiple variables in one statement.

```python
server1 = server2 = server3 = "running"

print(server1)
print(server2)
print(server3)
```

Output:

```text
running
running
running
```

### Updating Variable Values

Variables can be assigned new values during program execution.

```python
server_status = "stopped"

print(server_status)

server_status = "running"

print(server_status)
```

Output:

```text
stopped
running
```

The latest assigned value is used when accessing the variable.

## 4. Understanding Python Data Types

A data type defines what kind of value a variable stores.

Python provides several built-in data types.

| Data Type | Description | Example |
|---|---|---|
| `int` | Whole numbers | `100` |
| `float` | Decimal numbers | `25.5` |
| `complex` | Complex numbers | `2 + 3j` |
| `str` | Text | `"Ubuntu"` |
| `bool` | True or False | `True` |
| `NoneType` | Absence of a value | `None` |
| `list` | Ordered, changeable collection | `[10, 20, 30]` |
| `tuple` | Ordered, unchangeable collection | `(10, 20, 30)` |
| `set` | Collection of unique values | `{10, 20, 30}` |
| `dict` | Key-value collection | `{"name": "server"}` |

In this topic, we will focus on the basic data types and their operations.

Lists, tuples, sets, and dictionaries will be covered in detail in the Strings and Collections topic.

## 5. Numeric Data Types

Python provides three main numeric data types:

- Integer (`int`)
- Floating-point (`float`)
- Complex (`complex`)

### Integer (int)

An integer stores whole numbers without decimal points.

Example:

```python
server_count = 5
cpu_cores = 8
port_number = 8080

print(server_count)
print(cpu_cores)
print(port_number)
```

Output:

```text
5
8
8080
```

In DevOps automation, integers can be used to store port numbers, server counts, and CPU core counts.

### Float (float)

A float stores numbers with decimal points.

Example:

```python
cpu_usage = 45.5
memory_usage = 72.8
disk_usage = 60.25

print(cpu_usage)
print(memory_usage)
print(disk_usage)
```

Output:

```text
45.5
72.8
60.25
```

Float values are useful when working with server resource measurements such as CPU usage, memory usage, and disk utilization.

### Complex (complex)

A complex number contains a real part and an imaginary part.

Example:

```python
number = 2 + 3j

print(number)
print(type(number))
```

Output:

```text
(2+3j)
<class 'complex'>
```

Complex numbers are mainly used in mathematical and scientific applications. They are not commonly required for basic DevOps automation.

## 6. String Data Type

A string (`str`) is used to store text.

Strings can contain letters, numbers, symbols, and spaces.

Example:

```python
server_name = "ubuntu-server"
server_ip = "192.168.1.10"

print(server_name)
print(server_ip)
```

Output:

```text
ubuntu-server
192.168.1.10
```

Strings can be written using:

- Single quotes: `'Linux'`
- Double quotes: `"Linux"`
- Triple quotes: `'''Linux'''` or `"""Linux"""`

### String Concatenation

Concatenation means joining strings together.

```python
service_name = "nginx"
service_status = "running"

result = service_name + " - " + service_status

print(result)
```

Output:

```text
nginx - running
```

### f-Strings

An f-string allows us to insert variable values directly into a string.

```python
server_name = "ubuntu-server"
server_port = 8080

print(f"Server: {server_name}")
print(f"Port: {server_port}")
```

Output:

```text
Server: ubuntu-server
Port: 8080
```

We can also combine multiple variables in one message.

```python
application = "Laravel"
environment = "production"
status = "running"

print(f"{application} is {status} in {environment} environment")
```

Output:

```text
Laravel is running in production environment
```

f-strings are useful when generating readable logs, status messages, and reports.

## 7. Boolean Data Type

A Boolean (`bool`) represents one of two values:

- `True`
- `False`

Boolean values are commonly used in conditions and status checks.

Example:

```python
server_running = True
backup_completed = False

print(server_running)
print(backup_completed)
```

Output:

```text
True
False
```

Python also produces Boolean results when comparing values.

```python
cpu_usage = 85

print(cpu_usage > 80)
```

Output:

```text
True
```

Here, the result is `True` because CPU usage is greater than 80.

### Practical Example: Application Status

```python
application_running = True

if application_running:
    print("Application is available")
else:
    print("Application is unavailable")
```

Output:

```text
Application is available
```

**Important:** Python Boolean values must start with capital letters: `True` and `False`.

## 8. None Data Type

`None` represents the absence of a value.

It is useful when a variable does not yet have a meaningful value.

Example:

```python
server_ip = None

print(server_ip)
print(type(server_ip))
```

Output:

```text
None
<class 'NoneType'>
```

Later, we can assign a value:

```python
server_ip = None

server_ip = "192.168.1.10"

print(server_ip)
```

Output:

```text
192.168.1.10
```

### Checking for None

To check whether a variable contains `None`, use the `is` operator.

```python
server_ip = None

if server_ip is None:
    print("Server IP is not configured")
else:
    print("Server IP:", server_ip)
```

Output:

```text
Server IP is not configured
```

This is useful when a configuration value has not yet been provided.

## 9. Checking Data Types with type()

The `type()` function identifies the data type of a value.

Example:

```python
server_name = "ubuntu"
server_count = 5
cpu_usage = 45.5
server_running = True

print(type(server_name))
print(type(server_count))
print(type(cpu_usage))
print(type(server_running))
```

Output:

```text
<class 'str'>
<class 'int'>
<class 'float'>
<class 'bool'>
```

This is useful when debugging programs and checking the values received from different sources.

We can also check whether a value belongs to a particular type using `isinstance()`.

```python
server_count = 5

if isinstance(server_count, int):
    print("Server count is an integer")
else:
    print("Invalid data type")
```

Output:

```text
Server count is an integer
```

`isinstance()` returns `True` if the value belongs to the specified type; otherwise, it returns `False`.

## 10. Type Conversion and Type Casting

Type conversion means changing a value from one data type to another.

Python provides built-in functions for converting values.

| Function | Purpose |
|---|---|
| `int()` | Converts a suitable value to an integer |
| `float()` | Converts a suitable value to a float |
| `str()` | Converts a value to a string |
| `bool()` | Converts a value to a Boolean |

### String to Integer

```python
server_count = "10"

server_count = int(server_count)

print(server_count)
print(type(server_count))
```

Output:

```text
10
<class 'int'>
```

Here, the string `"10"` is converted into the integer `10`.

### Integer to Float

```python
cpu_cores = 8

cpu_cores = float(cpu_cores)

print(cpu_cores)
print(type(cpu_cores))
```

Output:

```text
8.0
<class 'float'>
```

### Integer to String

```python
server_port = 8080

server_port = str(server_port)

print("Server Port: " + server_port)
```

Output:

```text
Server Port: 8080
```

This is useful when combining numeric values with text.

### Float to Integer

```python
cpu_usage = 75.9

cpu_usage = int(cpu_usage)

print(cpu_usage)
```

Output:

```text
75
```

When converting a float to an integer using `int()`, the decimal portion is removed. It does not round to the nearest integer.

### Boolean Conversion

The `bool()` function converts a value into `True` or `False`.

```python
print(bool(1))
print(bool(0))
print(bool(""))
print(bool("Linux"))
```

Output:

```text
True
False
False
True
```

In Python:

- `0` is considered false.
- An empty string is considered false.
- A non-empty string is considered true.
- Non-zero numbers are considered true.

### Important: Invalid Conversion

Not every value can be converted successfully.

For example:

```python
server_count = "ten"

server_count = int(server_count)
```

This raises a `ValueError` because `"ten"` is not a valid integer representation.

We will learn how to handle conversion errors in the Exceptions and File Handling topic.

## 11. Arithmetic Operators

Arithmetic operators perform mathematical calculations.

| Operator | Name | Example | Result |
|---|---|---|---|
| `+` | Addition | `10 + 5` | `15` |
| `-` | Subtraction | `10 - 5` | `5` |
| `*` | Multiplication | `10 * 5` | `50` |
| `/` | Division | `10 / 5` | `2.0` |
| `//` | Floor Division | `10 // 3` | `3` |
| `%` | Modulus | `10 % 3` | `1` |
| `**` | Exponentiation | `2 ** 3` | `8` |

### Practical Example: Server Count

```python
total_servers = 10
active_servers = 7

inactive_servers = total_servers - active_servers

print("Total Servers:", total_servers)
print("Active Servers:", active_servers)
print("Inactive Servers:", inactive_servers)
```

Output:

```text
Total Servers: 10
Active Servers: 7
Inactive Servers: 3
```

### Understanding Modulus

The modulus operator `%` returns the remainder after division.

```python
total_storage = 100
used_storage = 65

remainder = total_storage % used_storage

print(remainder)
```

Output:

```text
35
```

Here, 100 divided by 65 leaves a remainder of 35.

For actual remaining storage calculations, use subtraction:

```python
total_storage = 100
used_storage = 65

remaining_storage = total_storage - used_storage

print("Remaining Storage:", remaining_storage, "GB")
```

Output:

```text
Remaining Storage: 35 GB
```

### Understanding Floor Division

Floor division (`//`) returns the quotient rounded down to the nearest whole number.

```python
total_requests = 25
servers = 4

requests_per_server = total_requests // servers

print(requests_per_server)
```

Output:

```text
6
```

Here, each server receives 6 requests if the total is divided as evenly as possible. One request remains undistributed.

## 12. Comparison Operators

Comparison operators compare two values and return either `True` or `False`.

| Operator | Meaning | Example |
|---|---|---|
| `==` | Equal to | `10 == 10` |
| `!=` | Not equal to | `10 != 5` |
| `>` | Greater than | `10 > 5` |
| `<` | Less than | `5 < 10` |
| `>=` | Greater than or equal to | `10 >= 10` |
| `<=` | Less than or equal to | `5 <= 10` |

Example:

```python
cpu_usage = 85

print(cpu_usage > 80)
print(cpu_usage < 50)
print(cpu_usage == 85)
print(cpu_usage != 85)
```

Output:

```text
True
False
True
False
```

### Practical Example: CPU Usage Check

```python
cpu_usage = 85
warning_limit = 80

if cpu_usage > warning_limit:
    print("Warning: High CPU usage")
else:
    print("CPU usage is normal")
```

Output:

```text
Warning: High CPU usage
```

Here, the program compares CPU usage with the configured warning limit.

Comparison operators are useful when checking server metrics, application conditions, and resource limits.

## 13. Logical Operators

Logical operators combine multiple conditions.

Python provides three logical operators:

| Operator | Description |
|---|---|
| `and` | True when both conditions are True |
| `or` | True when at least one condition is True |
| `not` | Reverses the Boolean result |

### AND Operator

Both conditions must be true.

```python
cpu_usage = 75
memory_usage = 80

if cpu_usage < 90 and memory_usage < 90:
    print("Server resource usage is within the configured limits")
```

Output:

```text
Server resource usage is within the configured limits
```

If either condition is false, the complete `and` expression becomes false.

### OR Operator

At least one condition must be true.

```python
cpu_usage = 95
memory_usage = 60

if cpu_usage > 90 or memory_usage > 90:
    print("Warning: High resource usage detected")
```

Output:

```text
Warning: High resource usage detected
```

Here, CPU usage exceeds the limit, so the condition is true even though memory usage is below the limit.

### NOT Operator

The `not` operator reverses a Boolean value.

```python
server_running = False

if not server_running:
    print("Server is not running")
```

Output:

```text
Server is not running
```

Logical operators are useful when multiple conditions must be checked together, such as checking CPU and memory usage or verifying application availability.

## 14. Assignment Operators

Assignment operators assign or update values stored in variables.

| Operator | Example | Equivalent Operation |
|---|---|---|
| `=` | `x = 10` | Assign 10 |
| `+=` | `x += 5` | `x = x + 5` |
| `-=` | `x -= 5` | `x = x - 5` |
| `*=` | `x *= 2` | `x = x * 2` |
| `/=` | `x /= 2` | `x = x / 2` |
| `//=` | `x //= 2` | `x = x // 2` |
| `%=` | `x %= 3` | `x = x % 3` |
| `**=` | `x **= 2` | `x = x ** 2` |

### Example: Updating Server Count

```python
server_count = 5

server_count += 3

print(server_count)
```

Output:

```text
8
```

The `+=` operator adds 3 to the existing value.

### Example: Updating Available Storage

```python
available_storage = 100

available_storage -= 25

print(available_storage)
```

Output:

```text
75
```

The `-=` operator subtracts 25 from the existing value.

Assignment operators make it easier to update variable values without repeating the variable name in the expression.

## 15. Membership Operators

Membership operators check whether a value exists inside a sequence or collection.

Python provides two membership operators:

- `in`
- `not in`

### Using in

Returns `True` when a value is found.

```python
environment = "production"

print("prod" in environment)
```

Output:

```text
True
```

Here, `"prod"` exists inside the string `"production"`.

### Using not in

Returns `True` when a value is not found.

```python
environment = "development"

print("production" not in environment)
```

Output:

```text
True
```

### Practical Example: Checking Configuration

```python
config_file = "nginx.conf"

if ".conf" in config_file:
    print("Configuration file detected")
else:
    print("This is not a configuration file")
```

Output:

```text
Configuration file detected
```

Membership operators are useful when checking whether a string contains a particular value or whether an item exists in a collection.

We will explore membership checks with lists, sets, and dictionaries in the Strings and Collections topic.

## 16. Identity Operators

Identity operators check whether two variables refer to the same object in memory.

Python provides:

- `is`
- `is not`

### Using is

```python
server_ip = None

print(server_ip is None)
```

Output:

```text
True
```

### Using is not

```python
server_ip = "192.168.1.10"

print(server_ip is not None)
```

Output:

```text
True
```

### Difference Between == and is

These operators have different purposes.

- `==` checks whether two values are equal.
- `is` checks whether two variables refer to the same object.

Example:

```python
server1 = ["web01", "web02"]
server2 = ["web01", "web02"]

print(server1 == server2)
print(server1 is server2)
```

Output:

```text
True
False
```

Both lists contain the same values, but they are separate objects created independently.

**Best Practice:** Use `==` for value comparison and `is` when checking object identity, especially when checking against `None`.

## 17. Operator Precedence

Operator precedence determines the order in which Python evaluates an expression.

For example:

```python
result = 10 + 5 * 2

print(result)
```

Output:

```text
20
```

Multiplication happens before addition.

The expression is evaluated as:

```text
10 + (5 * 2)
10 + 10
20
```

### Common Operator Precedence

From higher to lower precedence:

| Priority | Operators |
|---|---|
| 1 | `()` – Parentheses |
| 2 | `**` – Exponentiation |
| 3 | `+x`, `-x`, `~x` – Unary operators |
| 4 | `*`, `/`, `//`, `%` |
| 5 | `+`, `-` |
| 6 | Comparison, membership and identity operators |
| 7 | `not` |
| 8 | `and` |
| 9 | `or` |

Example:

```python
cpu_usage = 75
memory_usage = 85

result = cpu_usage > 80 or memory_usage > 80

print(result)
```

Output:

```text
True
```

The comparison operations are evaluated before the `or` operation.

### Using Parentheses

Parentheses can change the evaluation order.

```python
result = (10 + 5) * 2

print(result)
```

Output:

```text
30
```

Here, the addition happens first because it is inside parentheses.

**Best Practice:** Use parentheses when an expression contains multiple operators. This makes the code easier to read and reduces confusion.

## 18. Practical Example: Server Resource and Status Information

Now let's combine variables, data types, type conversion, and operators in a practical example.

Imagine we want to check the resource usage of a server.

The program will:

- Accept the server name.
- Accept CPU usage.
- Accept memory usage.
- Calculate the remaining storage.
- Check whether resource usage is within configured limits.
- Display the server status.

### Step 1: Create a Python File

```bash
nano server_status.py
```

### Step 2: Add the Following Code

```python
#!/usr/bin/env python3

print("================================")
print("       SERVER STATUS CHECK")
print("================================")

# Server information
server_name = input("Enter server name: ")

# Resource information
cpu_usage = float(input("Enter CPU usage (%): "))
memory_usage = float(input("Enter Memory usage (%): "))

total_storage = 100
used_storage = 65

remaining_storage = total_storage - used_storage

# Display server information
print("\nServer Information")
print("------------------------------")

print(f"Server Name: {server_name}")
print(f"CPU Usage: {cpu_usage}%")
print(f"Memory Usage: {memory_usage}%")
print(f"Remaining Storage: {remaining_storage} GB")

# Resource limits
cpu_limit = 80
memory_limit = 80

print("\nHealth Status")
print("------------------------------")

# Check resource usage
if cpu_usage > cpu_limit or memory_usage > memory_limit:
    print("Warning: High resource usage detected")
else:
    print("Server resource usage is normal")

print("================================")
```

### Step 3: Run the Program

```bash
python3 server_status.py
```

### Example Output

```text
================================
       SERVER STATUS CHECK
================================
Enter server name: ubuntu-server
Enter CPU usage (%): 45
Enter Memory usage (%): 60

Server Information
------------------------------
Server Name: ubuntu-server
CPU Usage: 45.0%
Memory Usage: 60.0%
Remaining Storage: 35 GB

Health Status
------------------------------
Server resource usage is normal
================================
```

### Understanding the Program

**1. Variable Assignment**

```python
server_name = input("Enter server name: ")
```

Stores the server name entered by the user.

**2. Type Conversion**

```python
cpu_usage = float(input("Enter CPU usage (%): "))
```

Converts the entered CPU usage from a string into a floating-point number.

**3. Arithmetic Operator**

```python
remaining_storage = total_storage - used_storage
```

Calculates the remaining storage using subtraction.

**4. Comparison Operators**

```python
cpu_usage > cpu_limit
```

Checks whether CPU usage exceeds the configured limit.

**5. Logical Operator**

```python
cpu_usage > cpu_limit or memory_usage > memory_limit
```

Checks whether either resource exceeds its limit.

**6. Conditional Result**

If either condition is true, the program displays a warning. Otherwise, it displays a normal status.

**Note:** This is a learning example. It accepts manually entered resource values and uses sample storage values. It does not collect actual CPU, memory, or disk usage from the server.

## Key Takeaways

- Create and assign variables using meaningful names.
- Understand Python variable naming rules and `snake_case`.
- Understand Python's basic data types, including integers, floats, complex numbers, strings, Booleans, and None.
- Check data types using `type()` and `isinstance()`.
- Convert values between data types using `int()`, `float()`, `str()`, and `bool()`.
- Perform calculations using arithmetic operators.
- Compare values using comparison operators.
- Combine multiple conditions using logical operators.
- Update variable values using assignment operators.
- Check whether a value exists using membership operators.
- Understand the difference between equality (`==`) and identity (`is`).
- Use operator precedence and parentheses to control expression evaluation.
- Combine variables, data types, and operators in a basic server status program.

These concepts are the foundation for writing Python programs that process information, evaluate conditions, and perform automation tasks.
