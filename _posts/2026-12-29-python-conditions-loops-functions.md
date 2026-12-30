---
layout: post
title: "Conditions, Loops & Functions"
date: 2026-12-29 10:15:00 +0000
categories: [DevOps, Bash & Python Scripting]
tags: [python, conditions, loops, functions]
mermaid: true
---

## 1. Introduction to Conditional Statements

Conditional statements allow a program to make decisions based on specific conditions.

In real-world DevOps environments, conditions are useful for:

- Checking whether a server is running or stopped.
- Verifying disk usage against a threshold.
- Checking whether a service is available.
- Deciding whether a deployment should continue.
- Handling different application environments.

For example, imagine a server monitoring script.

If CPU usage is above 80%, the script should display a warning. Otherwise, it should display that CPU usage is normal.

This decision-making process is handled using conditional statements.

Python mainly provides three conditional keywords:

- `if`
- `elif`
- `else`

## 2. if, elif and else

### if Statement

The `if` statement executes a block of code when a condition is true.

Syntax:

```python
if condition:
    # Code executes when condition is True
```

Example:

```python
cpu_usage = 75

if cpu_usage > 80:
    print("High CPU Usage Detected")
```

Output:

```text
```

The condition is false because CPU usage is 75. Therefore, the code inside the `if` block is not executed.

### if-else Statement

The `else` statement executes when the `if` condition is false.

```python
cpu_usage = 75

if cpu_usage > 80:
    print("High CPU Usage Detected")
else:
    print("CPU Usage is Normal")
```

Output:

```text
CPU Usage is Normal
```

Here, the condition is false, so the `else` block executes.

### if-elif-else Statement

The `elif` keyword means "else if".

It allows us to check multiple conditions.

```python
cpu_usage = 85

if cpu_usage >= 90:
    print("Critical CPU Usage")
elif cpu_usage >= 80:
    print("High CPU Usage")
elif cpu_usage >= 60:
    print("Moderate CPU Usage")
else:
    print("CPU Usage is Normal")
```

Output:

```text
High CPU Usage
```

Python checks conditions from top to bottom.

Once a condition becomes true, its block executes and the remaining conditions are skipped.

### Practical Example: Checking Disk Usage

```python
disk_usage = 92

if disk_usage >= 90:
    print("Critical: Disk space is almost full")
elif disk_usage >= 75:
    print("Warning: Disk usage is high")
else:
    print("Disk usage is normal")
```

Output:

```text
Critical: Disk space is almost full
```

This type of conditional logic is useful when building monitoring and alerting scripts.

## 3. Nested if Statements

A nested `if` statement means placing one conditional statement inside another conditional statement.

It is useful when a decision depends on multiple levels of conditions.

Example:

```python
server_status = "running"
application_status = "active"

if server_status == "running":
    print("Server is available")

    if application_status == "active":
        print("Application is running")
    else:
        print("Application is not active")

else:
    print("Server is unavailable")
```

Output:

```text
Server is available
Application is running
```

### Understanding the Logic

1. First, Python checks whether the server is running.
2. If the server is running, it checks the application status.
3. If both conditions are satisfied, it displays that the application is running.
4. If the server is stopped, the inner condition is not checked.

Nested conditions are useful when checking server availability, application health, and deployment requirements.

## 4. for Loops

A loop allows us to execute the same block of code multiple times.

Instead of writing the same statement repeatedly, we can use a loop.

The `for` loop is used to iterate over a sequence such as a list, tuple, string, or range of numbers.

Syntax:

```python
for variable in sequence:
    # Code to execute
```

### Basic for Loop

```python
servers = ["web01", "app01", "db01"]

for server in servers:
    print(server)
```

Output:

```text
web01
app01
db01
```

Here, the loop accesses each server name one by one.

### for Loop with Conditions

We can combine loops and conditional statements.

```python
servers = [
    {"name": "web01", "status": "running"},
    {"name": "app01", "status": "stopped"},
    {"name": "db01", "status": "running"}
]

for server in servers:
    if server["status"] == "running":
        print(server["name"], "is running")
    else:
        print(server["name"], "is stopped")
```

Output:

```text
web01 is running
app01 is stopped
db01 is running
```

This example checks the status of every server.

### Iterating Through a String

A `for` loop can also process individual characters in a string.

```python
service_name = "nginx"

for character in service_name:
    print(character)
```

Output:

```text
n
g
i
n
x
```

## 5. while Loops

A `while` loop repeatedly executes a block of code as long as a condition remains true.

Syntax:

```python
while condition:
    # Code to execute
```

Unlike a `for` loop, a `while` loop does not automatically move through a sequence. We usually update a variable inside the loop to control when it stops.

### Basic while Loop

```python
count = 1

while count <= 5:
    print(count)
    count += 1
```

Output:

```text
1
2
3
4
5
```

Here:

1. The loop starts with `count = 1`.
2. Python checks whether `count` is less than or equal to 5.
3. If the condition is true, the number is displayed.
4. `count += 1` increases the value by one.
5. The loop stops when the condition becomes false.

### while Loop with Server Checks

Imagine that we want to check a service several times until it becomes active.

```python
attempt = 1
service_status = "starting"

while service_status != "active" and attempt <= 3:
    print(f"Checking service... Attempt {attempt}")

    if attempt == 3:
        service_status = "active"

    attempt += 1

print("Service Status:", service_status)
```

Output:

```text
Checking service... Attempt 1
Checking service... Attempt 2
Checking service... Attempt 3
Service Status: active
```

This is a simplified example. The service status is changed manually inside the program, not retrieved from an actual server.

**Important:** Always make sure a `while` loop has a condition that can eventually become false. Otherwise, it may run indefinitely.

## 6. break, continue and pass

Python provides three useful statements to control loop execution.

### break

The `break` statement immediately terminates the loop.

Example:

```python
servers = ["web01", "app01", "db01", "cache01"]

for server in servers:
    if server == "db01":
        print("Database server found")
        break

    print(server)
```

Output:

```text
web01
app01
Database server found
```

When Python finds `db01`, the loop stops immediately.

### continue

The `continue` statement skips the current iteration and moves to the next iteration.

Example:

```python
servers = ["web01", "app01", "db01"]

for server in servers:
    if server == "app01":
        continue

    print(server)
```

Output:

```text
web01
db01
```

Here, `app01` is skipped, and the loop continues with the next server.

### pass

The `pass` statement does nothing.

It acts as a placeholder when Python requires a statement but we have not written the actual logic yet.

Example:

```python
server_status = "unknown"

if server_status == "running":
    print("Server is running")
elif server_status == "stopped":
    print("Server is stopped")
else:
    pass
```

Output:

```text
```

The program executes without an error, but nothing is displayed.

### Difference Between break, continue and pass

| Statement | Purpose |
|---|---|
| `break` | Stops the entire loop |
| `continue` | Skips the current iteration |
| `pass` | Does nothing; acts as a placeholder |

These statements help control how automation scripts process different situations.

## 7. range() Function

The `range()` function generates a sequence of numbers.

It is commonly used with `for` loops when we want to repeat something a specific number of times.

Syntax:

```python
range(start, stop, step)
```

- `start`: Starting number. Defaults to 0.
- `stop`: Ending boundary. This value is excluded.
- `step`: Difference between numbers. Defaults to 1.

### Using range() with One Argument

```python
for number in range(5):
    print(number)
```

Output:

```text
0
1
2
3
4
```

The sequence starts at 0 and stops before 5.

### Using Start and Stop

```python
for number in range(1, 6):
    print(number)
```

Output:

```text
1
2
3
4
5
```

### Using Step

```python
for number in range(2, 11, 2):
    print(number)
```

Output:

```text
2
4
6
8
10
```

Here, the step value is 2.

### Practical Example: Retry Attempts

```python
for attempt in range(1, 4):
    print(f"Connection attempt: {attempt}")
```

Output:

```text
Connection attempt: 1
Connection attempt: 2
Connection attempt: 3
```

This is useful when implementing retry logic in automation scripts.

## 8. Nested Loops

A nested loop means placing one loop inside another loop.

The inner loop executes completely for each iteration of the outer loop.

Example:

```python
environments = ["development", "testing"]
servers = ["web01", "db01"]

for environment in environments:
    print("Environment:", environment)

    for server in servers:
        print("Server:", server)

    print("----------------")
```

Output:

```text
Environment: development
Server: web01
Server: db01
----------------
Environment: testing
Server: web01
Server: db01
----------------
```

### Understanding the Execution

1. The outer loop selects an environment.
2. The inner loop processes all servers.
3. After completing the inner loop, the outer loop moves to the next environment.
4. This continues until all environments are processed.

Nested loops are useful when processing multiple environments, applications, and server groups.

However, avoid unnecessary nested loops in large automation tasks because they can increase execution time.

## 9. Introduction to Python Functions

A function is a reusable block of code designed to perform a specific task.

Instead of writing the same code repeatedly, we can define a function once and call it whenever required.

Functions are useful in DevOps automation for:

- Checking server health.
- Validating configuration files.
- Creating backups.
- Processing application logs.
- Checking deployment status.
- Automating repeated tasks.

For example, imagine that we need to check the status of multiple servers.

Instead of writing separate checking logic for every server, we can create one function and reuse it.

## 10. Defining and Calling Functions

Python uses the `def` keyword to define a function.

Syntax:

```python
def function_name():
    # Code to execute
```

### Creating a Function

```python
def greet():
    print("Welcome to Python Automation")

greet()
```

Output:

```text
Welcome to Python Automation
```

Here:

- `def` defines the function.
- `greet` is the function name.
- The indented statement is the function body.
- `greet()` calls the function.

### Calling a Function Multiple Times

```python
def check_server():
    print("Checking server status")

check_server()
check_server()
check_server()
```

Output:

```text
Checking server status
Checking server status
Checking server status
```

We define the function once and reuse it multiple times.

### Creating Multiple Functions

```python
def start_service():
    print("Starting service")

def stop_service():
    print("Stopping service")

def restart_service():
    print("Restarting service")

start_service()
stop_service()
restart_service()
```

Output:

```text
Starting service
Stopping service
Restarting service
```

Breaking a program into smaller functions makes the code easier to understand, test, and maintain.

## 11. Function Parameters and Arguments

Parameters and arguments allow us to pass information into functions.

- **Parameter:** A variable defined in the function definition.
- **Argument:** The actual value passed when calling the function.

### Function with One Parameter

```python
def check_server(server_name):
    print(f"Checking server: {server_name}")

check_server("web01")
```

Output:

```text
Checking server: web01
```

Here, `server_name` is the parameter, and `"web01"` is the argument.

### Function with Multiple Parameters

```python
def server_details(name, ip):
    print(f"Server Name: {name}")
    print(f"Server IP: {ip}")

server_details("web01", "192.168.1.10")
```

Output:

```text
Server Name: web01
Server IP: 192.168.1.10
```

### Positional Arguments

Values are assigned to parameters based on their position.

```python
def deploy_application(application, environment):
    print(f"Deploying {application} to {environment}")

deploy_application("Laravel", "production")
```

Output:

```text
Deploying Laravel to production
```

The first argument is assigned to `application`, and the second argument is assigned to `environment`.

### Keyword Arguments

We can specify parameter names when calling a function.

```python
def deploy_application(application, environment):
    print(f"Deploying {application} to {environment}")

deploy_application(environment="production", application="Laravel")
```

Output:

```text
Deploying Laravel to production
```

Keyword arguments make function calls easier to understand and allow arguments to be supplied in a different order.

## 12. Return Values

The `return` statement sends a result from a function back to the place where it was called.

A function can perform calculations or checks and return the result instead of directly displaying it.

### Function Without return

```python
def add_numbers(a, b):
    print(a + b)

result = add_numbers(10, 20)

print(result)
```

Output:

```text
30
None
```

The function displays the result but does not return it. Therefore, the variable `result` receives `None`.

### Function With return

```python
def add_numbers(a, b):
    return a + b

result = add_numbers(10, 20)

print(result)
```

Output:

```text
30
```

Here, the function returns the calculated value.

### Practical Example: Checking Server Status

```python
def check_status(status):
    if status == "running":
        return "Healthy"
    else:
        return "Unhealthy"

result = check_status("running")

print(result)
```

Output:

```text
Healthy
```

The returned value can be stored in a variable and reused in other parts of the program.

### Multiple return Values

Python allows a function to return multiple values.

```python
def server_details():
    name = "web01"
    ip = "192.168.1.10"

    return name, ip

server_name, server_ip = server_details()

print(server_name)
print(server_ip)
```

Output:

```text
web01
192.168.1.10
```

Python returns these values together as a tuple, which can be unpacked into separate variables.

## 13. Default and Keyword Arguments

Python allows us to assign default values to function parameters.

If an argument is not provided during the function call, the default value is used.

### Default Arguments

```python
def deploy_application(application, environment="testing"):
    print(f"Deploying {application} to {environment}")

deploy_application("Laravel")
deploy_application("Laravel", "production")
```

Output:

```text
Deploying Laravel to testing
Deploying Laravel to production
```

In the first call, the default environment is used.

In the second call, the provided argument replaces the default value.

### Multiple Default Arguments

```python
def server_configuration(name, port=80, environment="production"):
    print(f"Server: {name}")
    print(f"Port: {port}")
    print(f"Environment: {environment}")

server_configuration("web01")
```

Output:

```text
Server: web01
Port: 80
Environment: production
```

### Combining Positional and Keyword Arguments

```python
def server_configuration(name, port, environment):
    print(f"{name} uses port {port} in {environment}")

server_configuration("web01", port=8080, environment="testing")
```

Output:

```text
web01 uses port 8080 in testing
```

**Important:** Parameters with default values must come after parameters without default values.

Correct:

```python
def deploy(application, environment="testing"):
    print(application, environment)
```

Incorrect:

```python
# This will raise a SyntaxError
def deploy(environment="testing", application):
    print(application, environment)
```

## 14. Variable Scope: Local and Global

Variable scope defines where a variable can be accessed in a program.

Python mainly uses local and global scopes.

### Local Variables

A local variable is created inside a function and can normally be accessed only within that function.

```python
def server_check():
    status = "running"
    print(status)

server_check()
```

Output:

```text
running
```

The variable `status` belongs to the function.

Trying to access it outside the function will raise a `NameError`.

### Global Variables

A global variable is defined outside functions and can be accessed inside functions.

```python
environment = "production"

def show_environment():
    print(environment)

show_environment()
```

Output:

```text
production
```

### Using the global Keyword

The `global` keyword allows a function to reassign a global variable.

```python
server_status = "stopped"

def start_server():
    global server_status
    server_status = "running"

start_server()

print(server_status)
```

Output:

```text
running
```

Without `global`, assigning to `server_status` inside the function would create a local variable instead.

**Best Practice:** Avoid changing global variables unnecessarily. Passing values through function parameters and returning results usually makes programs easier to maintain and test.

## 15. Lambda Functions – Basics

A lambda function is a small anonymous function created using the `lambda` keyword.

It can contain only one expression.

Syntax:

```python
lambda arguments: expression
```

### Basic Lambda Function

```python
square = lambda number: number * number

print(square(5))
```

Output:

```text
25
```

Here:

- `lambda` creates the function.
- `number` is the parameter.
- `number * number` is the expression.
- The result is returned automatically.

### Lambda with Multiple Arguments

```python
add = lambda a, b: a + b

print(add(10, 20))
```

Output:

```text
30
```

### Lambda with Collections

Lambda functions are often used with functions such as `sorted()`.

```python
servers = [
    {"name": "web01", "cpu": 70},
    {"name": "app01", "cpu": 90},
    {"name": "db01", "cpu": 50}
]

sorted_servers = sorted(servers, key=lambda server: server["cpu"])

for server in sorted_servers:
    print(server["name"], server["cpu"])
```

Output:

```text
db01 50
web01 70
app01 90
```

Here, the lambda function tells `sorted()` to arrange server records based on their CPU usage.

Lambda functions are useful for short operations. For complex logic, normal functions defined using `def` are easier to read and maintain.

## 16. Practical Example: Server Status Monitoring Using Conditions, Loops & Functions

Now let's combine conditions, loops, and functions to build a simple server monitoring program.

Imagine that we have multiple servers and want to:

- Store server details.
- Check each server's status.
- Identify running and stopped servers.
- Display a summary.
- Generate an overall monitoring report.

### Step 1: Create a Python File

```bash
nano server_monitor.py
```

### Step 2: Add the Following Code

```python
#!/usr/bin/env python3

# Server information
servers = [
    {"name": "web01", "status": "running", "cpu": 45},
    {"name": "app01", "status": "stopped", "cpu": 0},
    {"name": "db01", "status": "running", "cpu": 85},
    {"name": "cache01", "status": "running", "cpu": 65}
]


# Function to check server status
def check_server(server):

    if server["status"] == "running":
        print(f"{server['name']} is running")

        if server["cpu"] >= 80:
            print("Warning: High CPU usage")

        elif server["cpu"] >= 60:
            print("Notice: Moderate CPU usage")

        else:
            print("CPU usage is normal")

        return "running"

    else:
        print(f"{server['name']} is stopped")
        return "stopped"


# Function to generate monitoring report
def generate_report(server_list):

    running_count = 0
    stopped_count = 0

    print("================================")
    print("       SERVER MONITORING")
    print("================================")

    for server in server_list:

        status = check_server(server)

        if status == "running":
            running_count += 1
        else:
            stopped_count += 1

        print("-------------------------------")

    print("\nMonitoring Summary")
    print("-------------------------------")

    print(f"Total Servers: {len(server_list)}")
    print(f"Running Servers: {running_count}")
    print(f"Stopped Servers: {stopped_count}")

    if stopped_count == 0:
        print("Overall Status: All servers are running")
    else:
        print("Overall Status: Some servers are stopped")

    print("================================")


# Start monitoring
generate_report(servers)
```

### Step 3: Run the Program

```bash
python3 server_monitor.py
```

### Example Output

```text
================================
       SERVER MONITORING
================================
web01 is running
CPU usage is normal
-------------------------------
app01 is stopped
-------------------------------
db01 is running
Warning: High CPU usage
-------------------------------
cache01 is running
Notice: Moderate CPU usage
-------------------------------

Monitoring Summary
-------------------------------
Total Servers: 4
Running Servers: 3
Stopped Servers: 1
Overall Status: Some servers are stopped
================================
```

### Understanding the Program

**1. Server Information**

```python
servers = [
    {"name": "web01", "status": "running", "cpu": 45},
    {"name": "app01", "status": "stopped", "cpu": 0}
]
```

Stores server information using a list of dictionaries.

**2. check_server() Function**

```python
def check_server(server):
```

Receives one server record and checks its status and CPU usage.

It uses conditional statements to identify different server conditions.

**3. generate_report() Function**

```python
def generate_report(server_list):
```

Receives the complete server list and processes each server using a `for` loop.

**4. Counting Server Status**

```python
if status == "running":
    running_count += 1
else:
    stopped_count += 1
```

Counts how many servers are running and stopped.

**5. Overall Monitoring Status**

```python
if stopped_count == 0:
    print("All servers are running")
else:
    print("Some servers are stopped")
```

Displays the overall status based on the number of stopped servers.

**Note:** This is a learning example using manually defined server information. It does not connect to actual servers, collect CPU metrics, or check real service availability. We will use Python modules and server commands in later automation topics to work with actual system information.

## Key Takeaways

- Use `if`, `elif`, and `else` to make decisions in Python programs.
- Use nested conditions when one decision depends on another.
- Use `for` loops to iterate through sequences and collections.
- Use `while` loops to repeat operations while a condition remains true.
- Control loop execution using `break`, `continue`, and `pass`.
- Use `range()` to generate number sequences.
- Understand how nested loops process multiple groups of data.
- Create reusable functions using the `def` keyword.
- Pass information to functions using parameters and arguments.
- Use `return` to send results back from functions.
- Understand positional, keyword, and default arguments.
- Differentiate local and global variable scope.
- Use lambda functions for simple operations.
- Combine conditions, loops, and functions to build automation scripts.

Conditions, loops, and functions are important building blocks of Python automation. They help us create reusable programs that can process data, make decisions, and automate repetitive DevOps tasks.
