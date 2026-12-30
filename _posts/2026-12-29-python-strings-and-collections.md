---
layout: post
title: "Strings and Collections"
date: 2026-12-29 10:10:00 +0000
categories: [DevOps, Bash & Python Scripting]
tags: [python, strings, collections]
mermaid: true
---

## 1. Introduction to Python Strings

A string is a sequence of characters used to store and work with text.

In Python, strings are represented using the `str` data type.

Strings are commonly used in DevOps automation to:

- Store server names and IP addresses.
- Read application configuration values.
- Process log messages.
- Search for specific text in files.
- Generate status reports.

Example:

```python
server_name = "web-server"
server_ip = "192.168.1.10"

print(server_name)
print(server_ip)
```

Output:

```text
web-server
192.168.1.10
```

Python provides several operations and methods to work with strings.

## 2. Creating and Accessing Strings

Strings can be created using single quotes, double quotes, or triple quotes.

### Single and Double Quotes

```python
application = 'nginx'
environment = "production"

print(application)
print(environment)
```

Output:

```text
nginx
production
```

Both single and double quotes create strings.

### Triple Quotes

Triple quotes are useful when storing text across multiple lines.

```python
config_message = """Application: nginx
Environment: production
Status: running"""

print(config_message)
```

Output:

```text
Application: nginx
Environment: production
Status: running
```

### Accessing Individual Characters

We can access individual characters in a string using their index positions.

Python indexing starts from `0`.

```python
server_name = "ubuntu"

print(server_name[0])
print(server_name[1])
print(server_name[2])
```

Output:

```text
u
b
u
```

Here:

- `server_name[0]` accesses the first character.
- `server_name[1]` accesses the second character.
- `server_name[2]` accesses the third character.

We can also access characters from the end using negative indexing.

```python
server_name = "ubuntu"

print(server_name[-1])
print(server_name[-2])
```

Output:

```text
u
t
```

Negative indexing starts from `-1` for the last character.

## 3. String Indexing and Slicing

Indexing accesses a single character, while slicing extracts a portion of a string.

### String Indexing

```python
application = "docker"

print(application[0])
print(application[3])
print(application[-1])
```

Output:

```text
d
k
r
```

### String Slicing

The slicing syntax is:

```python
string[start:end]
```

- `start` is the position where extraction begins.
- `end` is the position where extraction stops.
- The ending position is not included.

Example:

```python
server_name = "production-server"

print(server_name[0:10])
print(server_name[11:17])
```

Output:

```text
production
server
```

### Omitting Start and End Positions

We can omit the start or end position.

```python
server_name = "ubuntu-server"

print(server_name[:6])
print(server_name[7:])
print(server_name[:])
```

Output:

```text
ubuntu
server
ubuntu-server
```

### Using Step in Slicing

A third value specifies the step size.

Syntax:

```python
string[start:end:step]
```

Example:

```python
environment = "production"

print(environment[::2])
print(environment[::-1])
```

Output:

```text
pouto
noitcudorp
```

Here:

- `environment[::2]` selects every second character.
- `environment[::-1]` reverses the string.

**Important:** Strings are immutable in Python. This means we cannot directly change an individual character after creating a string.

For example:

```python
server_name = "ubuntu"

# This will raise a TypeError
server_name[0] = "U"
```

Instead, create a new string:

```python
server_name = "ubuntu"

server_name = "U" + server_name[1:]

print(server_name)
```

Output:

```text
Ubuntu
```

## 4. String Length and Common Methods

Python provides built-in functions and methods to work with strings.

### len()

The `len()` function returns the number of characters in a string.

```python
server_name = "ubuntu-server"

print(len(server_name))
```

Output:

```text
13
```

Spaces and special characters are also counted.

### upper()

Converts all characters into uppercase.

```python
environment = "production"

print(environment.upper())
```

Output:

```text
PRODUCTION
```

### lower()

Converts all characters into lowercase.

```python
environment = "PRODUCTION"

print(environment.lower())
```

Output:

```text
production
```

### capitalize()

Converts the first character to uppercase and the remaining characters to lowercase.

```python
service_name = "NGINX SERVICE"

print(service_name.capitalize())
```

Output:

```text
Nginx service
```

### title()

Converts the first character of each word to uppercase.

```python
message = "server deployment completed"

print(message.title())
```

Output:

```text
Server Deployment Completed
```

### strip()

Removes whitespace from the beginning and end of a string.

```python
server_name = "   ubuntu-server   "

print(server_name.strip())
```

Output:

```text
ubuntu-server
```

Other related methods:

- `lstrip()` removes whitespace from the beginning.
- `rstrip()` removes whitespace from the end.

### Practical Example: Cleaning Server Input

```python
server_name = "   WEB-SERVER   "

server_name = server_name.strip().lower()

print(server_name)
```

Output:

```text
web-server
```

This is useful when cleaning user input before processing it in an automation script.

## 5. String Searching and Replacing

Python provides methods to search for text and replace existing text inside strings.

### find()

The `find()` method returns the index position of the first matching text.

```python
log_message = "Application started successfully"

position = log_message.find("started")

print(position)
```

Output:

```text
12
```

If the text is not found, `find()` returns `-1`.

```python
log_message = "Application started successfully"

print(log_message.find("failed"))
```

Output:

```text
-1
```

### index()

The `index()` method also returns the position of matching text.

```python
message = "Server deployment completed"

print(message.index("deployment"))
```

Output:

```text
7
```

**Difference:**

- `find()` returns `-1` when the text is not found.
- `index()` raises a `ValueError` when the text is not found.

### count()

The `count()` method counts how many times a substring appears.

```python
log_message = "error: connection failed, error: timeout"

print(log_message.count("error"))
```

Output:

```text
2
```

### replace()

The `replace()` method replaces matching text with new text.

```python
log_message = "Application failed to start"

updated_message = log_message.replace("failed", "started")

print(updated_message)
```

Output:

```text
Application started to start
```

The replacement changes only the matching word. It does not automatically correct the rest of the sentence.

A more suitable example:

```python
service_status = "nginx is stopped"

updated_status = service_status.replace("stopped", "running")

print(updated_status)
```

Output:

```text
nginx is running
```

### startswith() and endswith()

These methods check whether a string starts or ends with specific text.

```python
file_name = "application.log"

print(file_name.startswith("application"))
print(file_name.endswith(".log"))
```

Output:

```text
True
True
```

These methods are useful when identifying file names and processing log files.

## 6. String Splitting and Joining

Python provides `split()` and `join()` to divide strings and combine multiple strings.

### split()

The `split()` method divides a string into smaller parts and returns a list.

```python
server_details = "web01,192.168.1.10,production"

details = server_details.split(",")

print(details)
```

Output:

```text
['web01', '192.168.1.10', 'production']
```

Here, the comma is used as the separator.

### Splitting by Space

```python
message = "server deployment completed"

words = message.split()

print(words)
```

Output:

```text
['server', 'deployment', 'completed']
```

When no separator is provided, Python splits using whitespace.

### join()

The `join()` method combines strings using a specified separator.

```python
servers = ["web01", "web02", "db01"]

server_list = ", ".join(servers)

print(server_list)
```

Output:

```text
web01, web02, db01
```

### Practical Example: Processing Server Details

```python
server_details = "web01,192.168.1.10,production"

name, ip, environment = server_details.split(",")

print("Server Name:", name)
print("Server IP:", ip)
print("Environment:", environment)
```

Output:

```text
Server Name: web01
Server IP: 192.168.1.10
Environment: production
```

This example assumes the input contains exactly three comma-separated values.

## 7. String Formatting with f-Strings

String formatting allows us to insert values into text and control how those values are displayed.

We already introduced basic f-strings in the previous topic. Here, we will look at some useful formatting options.

### Formatting Decimal Values

```python
cpu_usage = 75.6789

print(f"CPU Usage: {cpu_usage:.2f}%")
```

Output:

```text
CPU Usage: 75.68%
```

`.2f` displays the number with two decimal places.

### Formatting Numbers with Width

```python
server_id = 7

print(f"Server ID: {server_id:03d}")
```

Output:

```text
Server ID: 007
```

`03d` displays an integer using at least three digits, adding zeros at the beginning when needed.

### Formatting Dates and Status Messages

```python
application = "Laravel"
status = "running"
environment = "production"

message = (
    f"Application: {application}\n"
    f"Status: {status}\n"
    f"Environment: {environment}"
)

print(message)
```

Output:

```text
Application: Laravel
Status: running
Environment: production
```

Formatted strings are useful when generating application logs, monitoring reports, and deployment messages.

## 8. Introduction to Python Collections

A collection is a data structure used to store multiple values in a single variable.

Python provides four commonly used collection types:

| Collection | Ordered | Changeable | Duplicate Values |
|---|---|---|---|
| List | Yes | Yes | Allowed |
| Tuple | Yes | No | Allowed |
| Set | No guaranteed order | Yes | Not allowed |
| Dictionary | Yes | Yes | Keys must be unique |

These collections are useful when working with multiple servers, ports, configurations, and application details.

For example, instead of creating separate variables for every server, we can store multiple server names inside a collection.

The following sections explain each collection type.

## 9. Lists – Creating, Accessing and Modifying

A list stores multiple values in a single variable.

Lists are:

- Ordered.
- Changeable.
- Allowed to contain duplicate values.
- Able to store different data types.

Lists are created using square brackets `[]`.

### Creating a List

```python
servers = ["web01", "web02", "db01"]

print(servers)
```

Output:

```text
['web01', 'web02', 'db01']
```

### Accessing List Elements

List indexing starts from `0`.

```python
servers = ["web01", "web02", "db01"]

print(servers[0])
print(servers[1])
print(servers[-1])
```

Output:

```text
web01
web02
db01
```

### Modifying List Elements

Lists are changeable, so we can update individual elements.

```python
servers = ["web01", "web02", "db01"]

servers[1] = "app01"

print(servers)
```

Output:

```text
['web01', 'app01', 'db01']
```

### Adding Elements

We can add new elements using `append()`.

```python
servers = ["web01", "web02"]

servers.append("db01")

print(servers)
```

Output:

```text
['web01', 'web02', 'db01']
```

### Removing Elements

We can remove elements using `remove()`.

```python
servers = ["web01", "web02", "db01"]

servers.remove("web02")

print(servers)
```

Output:

```text
['web01', 'db01']
```

### List Slicing

We can extract multiple elements using slicing.

```python
servers = ["web01", "web02", "app01", "db01"]

print(servers[0:2])
print(servers[2:])
```

Output:

```text
['web01', 'web02']
['app01', 'db01']
```

## 10. List Methods and Operations

Python provides several methods to manage list elements.

### append()

Adds one element to the end of a list.

```python
servers = ["web01", "web02"]

servers.append("db01")

print(servers)
```

Output:

```text
['web01', 'web02', 'db01']
```

### extend()

Adds multiple elements from another iterable to the end of a list.

```python
servers = ["web01", "web02"]

new_servers = ["app01", "db01"]

servers.extend(new_servers)

print(servers)
```

Output:

```text
['web01', 'web02', 'app01', 'db01']
```

### insert()

Adds an element at a specific index.

```python
servers = ["web01", "db01"]

servers.insert(1, "app01")

print(servers)
```

Output:

```text
['web01', 'app01', 'db01']
```

### pop()

Removes and returns an element using its index.

```python
servers = ["web01", "web02", "db01"]

removed_server = servers.pop(1)

print("Removed:", removed_server)
print("Remaining:", servers)
```

Output:

```text
Removed: web02
Remaining: ['web01', 'db01']
```

If no index is provided, `pop()` removes the last element.

### sort()

Sorts list elements in ascending order by default.

```python
server_names = ["db01", "app01", "web01"]

server_names.sort()

print(server_names)
```

Output:

```text
['app01', 'db01', 'web01']
```

### reverse()

Reverses the current order of list elements.

```python
servers = ["web01", "app01", "db01"]

servers.reverse()

print(servers)
```

Output:

```text
['db01', 'app01', 'web01']
```

### count()

Counts how many times a value appears.

```python
statuses = ["running", "stopped", "running", "running"]

print(statuses.count("running"))
```

Output:

```text
3
```

### index()

Returns the index of the first matching element.

```python
servers = ["web01", "app01", "db01"]

print(servers.index("app01"))
```

Output:

```text
1
```

### copy()

Creates a shallow copy of a list.

```python
servers = ["web01", "db01"]

backup_servers = servers.copy()

backup_servers.append("app01")

print("Original:", servers)
print("Copy:", backup_servers)
```

Output:

```text
Original: ['web01', 'db01']
Copy: ['web01', 'db01', 'app01']
```

The original list remains unchanged because we modified the copied list.

### clear()

Removes all elements from a list.

```python
servers = ["web01", "app01", "db01"]

servers.clear()

print(servers)
```

Output:

```text
[]
```

**Important:** Methods such as `append()`, `extend()`, `sort()`, and `reverse()` modify the existing list. They do not return a new sorted or updated list.

## 11. Tuples – Creating and Accessing

A tuple stores multiple values in a single variable.

Tuples are:

- Ordered.
- Unchangeable after creation.
- Allowed to contain duplicate values.
- Able to store different data types.

Tuples are created using parentheses `()`.

### Creating a Tuple

```python
server_details = ("web01", "192.168.1.10", 8080)

print(server_details)
```

Output:

```text
('web01', '192.168.1.10', 8080)
```

### Accessing Tuple Elements

We can access tuple elements using indexes.

```python
server_details = ("web01", "192.168.1.10", 8080)

print(server_details[0])
print(server_details[1])
print(server_details[2])
```

Output:

```text
web01
192.168.1.10
8080
```

### Tuple Slicing

```python
server_details = ("web01", "192.168.1.10", 8080)

print(server_details[0:2])
```

Output:

```text
('web01', '192.168.1.10')
```

### Tuple Immutability

Tuples cannot be modified after creation.

```python
server_details = ("web01", "192.168.1.10", 8080)

# This will raise a TypeError
server_details[0] = "app01"
```

If we need different values, we can create a new tuple.

```python
server_details = ("web01", "192.168.1.10", 8080)

updated_details = ("app01", "192.168.1.20", 8080)

print(updated_details)
```

Output:

```text
('app01', '192.168.1.20', 8080)
```

### Single-Element Tuple

A single-element tuple requires a comma.

```python
server = ("web01",)

print(type(server))
```

Output:

```text
<class 'tuple'>
```

Without the comma, Python treats the value as a normal string inside parentheses.

### Tuple Methods

Tuples provide two commonly used methods.

**count()**

```python
statuses = ("running", "stopped", "running")

print(statuses.count("running"))
```

Output:

```text
2
```

**index()**

```python
servers = ("web01", "app01", "db01")

print(servers.index("app01"))
```

Output:

```text
1
```

Tuples are useful when storing grouped values that should remain unchanged during program execution.

## 12. Sets – Unique Values and Set Operations

A set is a collection used to store unique values.

Sets are:

- Unordered.
- Changeable.
- Not allowed to contain duplicate elements.
- Not accessed using indexes.

Sets are created using curly braces `{}` or the `set()` function.

### Creating a Set

```python
server_names = {"web01", "app01", "db01"}

print(server_names)
```

Output:

```text
{'web01', 'app01', 'db01'}
```

The displayed order may vary because sets do not guarantee a fixed element order.

### Removing Duplicate Values

Sets automatically remove duplicate values.

```python
server_names = {"web01", "app01", "web01", "db01"}

print(server_names)
```

Output:

```text
{'web01', 'app01', 'db01'}
```

Each unique value is stored only once.

### Adding Elements

Use `add()` to insert one element.

```python
servers = {"web01", "app01"}

servers.add("db01")

print(servers)
```

Output:

```text
{'web01', 'app01', 'db01'}
```

### Updating a Set

Use `update()` to add multiple elements.

```python
servers = {"web01", "app01"}

servers.update(["db01", "cache01"])

print(servers)
```

Output:

```text
{'web01', 'app01', 'db01', 'cache01'}
```

The display order is not guaranteed.

### Removing Elements

Use `remove()` to remove an element.

```python
servers = {"web01", "app01", "db01"}

servers.remove("app01")

print(servers)
```

Output:

```text
{'web01', 'db01'}
```

If the element does not exist, `remove()` raises a `KeyError`.

Use `discard()` when you want to avoid an error if the element is missing.

```python
servers = {"web01", "db01"}

servers.discard("app01")

print(servers)
```

Output:

```text
{'web01', 'db01'}
```

### Set Union

Union combines all unique elements from two sets.

```python
production_servers = {"web01", "db01"}
testing_servers = {"web02", "db01"}

all_servers = production_servers.union(testing_servers)

print(all_servers)
```

Output:

```text
{'web01', 'web02', 'db01'}
```

### Set Intersection

Intersection returns elements that exist in both sets.

```python
production_servers = {"web01", "db01"}
testing_servers = {"web02", "db01"}

common_servers = production_servers.intersection(testing_servers)

print(common_servers)
```

Output:

```text
{'db01'}
```

### Set Difference

Difference returns elements present in the first set but not in the second set.

```python
production_servers = {"web01", "db01"}
testing_servers = {"web02", "db01"}

production_only = production_servers.difference(testing_servers)

print(production_only)
```

Output:

```text
{'web01'}
```

Set operations are useful when comparing server inventories, removing duplicate entries, and identifying common or missing items.

## 13. Dictionaries – Key-Value Pairs

A dictionary stores data in key-value pairs.

Each key is used to access its corresponding value.

Dictionaries are:

- Ordered by insertion order in modern Python.
- Changeable.
- Written using curly braces `{}`.
- Designed to use unique keys.

### Creating a Dictionary

```python
server = {
    "name": "web01",
    "ip": "192.168.1.10",
    "port": 8080,
    "status": "running"
}

print(server)
```

Output:

```text
{'name': 'web01', 'ip': '192.168.1.10', 'port': 8080, 'status': 'running'}
```

### Accessing Dictionary Values

We can access values using their keys.

```python
server = {
    "name": "web01",
    "ip": "192.168.1.10",
    "port": 8080
}

print(server["name"])
print(server["ip"])
print(server["port"])
```

Output:

```text
web01
192.168.1.10
8080
```

### Using get()

The `get()` method retrieves a value using its key.

```python
server = {
    "name": "web01",
    "status": "running"
}

print(server.get("name"))
print(server.get("ip"))
```

Output:

```text
web01
None
```

Unlike direct key access, `get()` returns `None` when the key does not exist, unless a different default is provided.

```python
print(server.get("ip", "Not configured"))
```

Output:

```text
Not configured
```

### Adding New Key-Value Pairs

```python
server = {
    "name": "web01",
    "status": "running"
}

server["environment"] = "production"

print(server)
```

Output:

```text
{'name': 'web01', 'status': 'running', 'environment': 'production'}
```

### Updating Existing Values

```python
server = {
    "name": "web01",
    "status": "stopped"
}

server["status"] = "running"

print(server)
```

Output:

```text
{'name': 'web01', 'status': 'running'}
```

### Removing Key-Value Pairs

Use `pop()` to remove a specific key and return its value.

```python
server = {
    "name": "web01",
    "ip": "192.168.1.10",
    "status": "running"
}

removed_status = server.pop("status")

print("Removed:", removed_status)
print(server)
```

Output:

```text
Removed: running
{'name': 'web01', 'ip': '192.168.1.10'}
```

## 14. Dictionary Methods and Operations

Python provides several methods to work with dictionaries.

### keys()

Returns all dictionary keys.

```python
server = {
    "name": "web01",
    "ip": "192.168.1.10",
    "status": "running"
}

print(server.keys())
```

Output:

```text
dict_keys(['name', 'ip', 'status'])
```

### values()

Returns all dictionary values.

```python
server = {
    "name": "web01",
    "ip": "192.168.1.10",
    "status": "running"
}

print(server.values())
```

Output:

```text
dict_values(['web01', '192.168.1.10', 'running'])
```

### items()

Returns key-value pairs.

```python
server = {
    "name": "web01",
    "status": "running"
}

print(server.items())
```

Output:

```text
dict_items([('name', 'web01'), ('status', 'running')])
```

### update()

Adds new key-value pairs or updates existing values.

```python
server = {
    "name": "web01",
    "status": "stopped"
}

server.update({
    "status": "running",
    "environment": "production"
})

print(server)
```

Output:

```text
{'name': 'web01', 'status': 'running', 'environment': 'production'}
```

### pop()

Removes a specified key and returns its value.

```python
server = {
    "name": "web01",
    "status": "running"
}

status = server.pop("status")

print(status)
print(server)
```

Output:

```text
running
{'name': 'web01'}
```

### setdefault()

Returns the value of a key if it exists. Otherwise, it inserts the key with a default value.

```python
server = {
    "name": "web01"
}

server.setdefault("status", "unknown")

print(server)
```

Output:

```text
{'name': 'web01', 'status': 'unknown'}
```

### clear()

Removes all dictionary items.

```python
server = {
    "name": "web01",
    "status": "running"
}

server.clear()

print(server)
```

Output:

```text
{}
```

### Checking Whether a Key Exists

We can use the `in` operator to check whether a key exists in a dictionary.

```python
server = {
    "name": "web01",
    "status": "running"
}

print("name" in server)
print("ip" in server)
```

Output:

```text
True
False
```

**Important:** When used with a dictionary, `in` checks keys by default, not values.

## 15. Iterating Through Collections

Iteration means accessing collection elements one by one.

Python uses `for` loops to iterate through lists, tuples, sets, and dictionaries.

### Iterating Through a List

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

### Iterating Through a Tuple

```python
server_ports = (80, 443, 8080)

for port in server_ports:
    print(port)
```

Output:

```text
80
443
8080
```

### Iterating Through a Set

```python
services = {"nginx", "mysql", "redis"}

for service in services:
    print(service)
```

Output:

```text
nginx
mysql
redis
```

The order of set elements is not guaranteed, so the output order may vary.

### Iterating Through a Dictionary

We can access dictionary keys and values using `items()`.

```python
server = {
    "name": "web01",
    "ip": "192.168.1.10",
    "status": "running"
}

for key, value in server.items():
    print(f"{key}: {value}")
```

Output:

```text
name: web01
ip: 192.168.1.10
status: running
```

### Using enumerate()

The `enumerate()` function provides both the index and the value while iterating.

```python
servers = ["web01", "app01", "db01"]

for index, server in enumerate(servers, start=1):
    print(f"{index}. {server}")
```

Output:

```text
1. web01
2. app01
3. db01
```

This is useful when displaying numbered server lists or inventory reports.

## 16. Nested Collections

A nested collection means storing one collection inside another collection.

For example, a list can contain dictionaries, and a dictionary can contain lists.

This is useful when storing information about multiple servers in one structure.

### List of Dictionaries

```python
servers = [
    {
        "name": "web01",
        "ip": "192.168.1.10",
        "status": "running"
    },
    {
        "name": "app01",
        "ip": "192.168.1.20",
        "status": "stopped"
    },
    {
        "name": "db01",
        "ip": "192.168.1.30",
        "status": "running"
    }
]

print(servers[0]["name"])
print(servers[1]["status"])
```

Output:

```text
web01
stopped
```

Here:

- The outer list stores multiple server records.
- Each dictionary stores the details of one server.
- Dictionary keys are used to access individual values.

### Iterating Through Nested Collections

```python
for server in servers:
    print(f"Name: {server['name']}")
    print(f"IP: {server['ip']}")
    print(f"Status: {server['status']}")
    print("--------------------")
```

Output:

```text
Name: web01
IP: 192.168.1.10
Status: running
--------------------
Name: app01
IP: 192.168.1.20
Status: stopped
--------------------
Name: db01
IP: 192.168.1.30
Status: running
--------------------
```

Nested collections help organize structured information in automation scripts.

## 17. Practical Example: Managing Server Configurations Using Collections

Now let's combine strings, lists, sets, tuples, and dictionaries in a practical example.

Imagine we have multiple servers in an infrastructure environment.

We want to:

- Store server information.
- Maintain a list of server names.
- Store unique application ports.
- Keep fixed environment names.
- Identify servers that are running or stopped.
- Display a server inventory report.

### Step 1: Create a Python File

```bash
nano server_inventory.py
```

### Step 2: Add the Following Code

```python
#!/usr/bin/env python3

# Server configuration details
servers = [
    {
        "name": "web01",
        "ip": "192.168.1.10",
        "status": "running",
        "port": 80
    },
    {
        "name": "app01",
        "ip": "192.168.1.20",
        "status": "stopped",
        "port": 8080
    },
    {
        "name": "db01",
        "ip": "192.168.1.30",
        "status": "running",
        "port": 3306
    }
]

# Store server names
server_names = []

# Store unique ports
server_ports = set()

# Fixed environments
environments = ("development", "testing", "production")

# Collect server information
for server in servers:
    server_names.append(server["name"])
    server_ports.add(server["port"])

# Display server inventory
print("================================")
print("       SERVER INVENTORY")
print("================================")

for server in servers:
    print(f"Name: {server['name']}")
    print(f"IP: {server['ip']}")
    print(f"Status: {server['status']}")
    print(f"Port: {server['port']}")
    print("------------------------------")

# Display summary
running_servers = [
    server["name"]
    for server in servers
    if server["status"] == "running"
]

stopped_servers = [
    server["name"]
    for server in servers
    if server["status"] == "stopped"
]

print("\nInventory Summary")
print("------------------------------")

print(f"Total Servers: {len(server_names)}")
print(f"Running Servers: {len(running_servers)}")
print(f"Stopped Servers: {len(stopped_servers)}")

print("\nRunning:", ", ".join(running_servers))
print("Stopped:", ", ".join(stopped_servers))

print("\nUnique Ports:", sorted(server_ports))
print("Environments:", ", ".join(environments))

print("================================")
```

### Step 3: Run the Program

```bash
python3 server_inventory.py
```

### Example Output

```text
================================
       SERVER INVENTORY
================================
Name: web01
IP: 192.168.1.10
Status: running
Port: 80
------------------------------
Name: app01
IP: 192.168.1.20
Status: stopped
Port: 8080
------------------------------
Name: db01
IP: 192.168.1.30
Status: running
Port: 3306
------------------------------

Inventory Summary
------------------------------
Total Servers: 3
Running Servers: 2
Stopped Servers: 1

Running: web01, db01
Stopped: app01

Unique Ports: [80, 3306, 8080]
Environments: development, testing, production
================================
```

### Understanding the Program

**1. List of Dictionaries**

```python
servers = [
    {"name": "web01", "ip": "192.168.1.10", "status": "running", "port": 80},
    {"name": "app01", "ip": "192.168.1.20", "status": "stopped", "port": 8080}
]
```

Stores multiple server records, with each dictionary representing one server.

**2. List**

```python
server_names = []
```

Stores server names collected from the server records.

**3. Set**

```python
server_ports = set()
```

Stores unique port numbers without duplicates.

**4. Tuple**

```python
environments = ("development", "testing", "production")
```

Stores a fixed group of environment names.

**5. Loop**

```python
for server in servers:
    server_names.append(server["name"])
```

Processes each server record and adds its name to the list.

**6. List Comprehension**

```python
running_servers = [
    server["name"]
    for server in servers
    if server["status"] == "running"
]
```

A list comprehension creates a new list using an expression and an optional condition.

Here, it collects only the names of servers whose status is `running`.

**7. len() and join()**

```python
print(len(server_names))
print(", ".join(running_servers))
```

- `len()` counts the number of server names.
- `join()` combines server names into one readable string.

**Note:** This is a learning example using manually defined server information. It does not connect to actual servers or retrieve live server configurations.

## Key Takeaways

- Create and access strings using indexing and slicing.
- Use string methods such as `upper()`, `lower()`, `strip()`, `find()`, and `replace()`.
- Split strings into smaller parts using `split()` and combine them using `join()`.
- Format readable messages using f-strings.
- Understand the four main Python collections: Lists, Tuples, Sets, and Dictionaries.
- Add, update, remove, and access list elements using list methods.
- Use tuples to store ordered values that should not be changed.
- Use sets to store unique values and perform set operations.
- Store structured information using dictionary key-value pairs.
- Iterate through collections using `for` loops and `enumerate()`.
- Organize related information using nested collections.
- Combine different collection types to manage server inventory information.

Strings and collections help us organize, process, and manage data efficiently. These concepts are important for building Python automation scripts used in DevOps environments.
