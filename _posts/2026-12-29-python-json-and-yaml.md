---
layout: post
title: "JSON and YAML Handling"
date: 2026-12-29 10:30:00 +0000
categories: [DevOps, Bash & Python Scripting]
tags: [python, json, yaml]
mermaid: true
---

## 1. Introduction to JSON

In software applications, we often need to store and exchange data between different systems.

For example, an application may need to store:

- Server information.
- Database configuration.
- Application settings.
- User information.
- API responses.

**JSON (JavaScript Object Notation)** is a lightweight data format used to store and exchange structured data.

Although JSON was derived from JavaScript, it is language-independent and can be used with Python, Java, PHP, JavaScript, and many other programming languages.

JSON is widely used in APIs, application configuration, and automation.

### Example of JSON Data

```json
{
  "server": "web01",
  "ip": "192.168.1.10",
  "status": "running",
  "port": 8080
}
```

This JSON document contains information about a server.

Python provides a built-in module called `json` to work with JSON data.

We do not need to install an additional package to use it.

## 2. Understanding JSON Structure and Data Types

JSON supports different data types to represent structured information.

### Common JSON Data Types

| JSON Type | Example | Description |
|---|---|---|
| String | `"Ubuntu"` | Text value |
| Number | `8080` | Integer or decimal number |
| Boolean | `true` | True or false |
| Null | `null` | No value |
| Array | `["web01", "db01"]` | Ordered collection |
| Object | `{"name": "web01"}` | Key-value collection |

### Example: JSON Object

```json
{
  "name": "web01",
  "operating_system": "Ubuntu",
  "port": 8080,
  "active": true,
  "owner": null
}
```

Here:

- `name` is a string.
- `operating_system` is a string.
- `port` is a number.
- `active` is a boolean.
- `owner` is null.

### Example: JSON Array

```json
{
  "servers": [
    "web01",
    "web02",
    "db01"
  ]
}
```

An array stores multiple values in an ordered collection.

### Example: Nested JSON Object

JSON objects and arrays can be placed inside other objects.

```json
{
  "application": {
    "name": "Inventory App",
    "environment": "production"
  },
  "database": {
    "host": "192.168.1.20",
    "port": 3306
  }
}
```

This structure is useful for organizing application configuration.

### JSON Rules to Remember

- Object keys must be strings.
- Use double quotes for strings and object keys.
- Separate key-value pairs using commas.
- Use `{}` for objects.
- Use `[]` for arrays.
- JSON does not support comments.
- JSON does not support trailing commas.

Understanding these rules helps us create valid JSON documents.

## 3. Reading JSON Files Using Python

Python provides the built-in `json` module to read and process JSON files.

Let's create a JSON file and read its contents using Python.

### Step 1: Create a JSON File

Create a file named `server.json`.

```json
{
  "name": "web01",
  "ip": "192.168.1.10",
  "status": "running",
  "port": 8080
}
```

### Step 2: Read the JSON File

Create a Python file named `main.py`.

```python
import json

with open("server.json", "r") as file:
    server = json.load(file)

print(server)
```

Output:

```text
{'name': 'web01', 'ip': '192.168.1.10', 'status': 'running', 'port': 8080}
```

Here:

- `import json` imports Python's JSON module.
- `open()` opens the JSON file.
- `json.load()` reads the JSON document and converts it into Python objects.
- `server` stores the resulting Python dictionary.

### Accessing Individual Values

After loading the JSON file, we can access its values using dictionary keys.

```python
import json

with open("server.json", "r") as file:
    server = json.load(file)

print("Server Name:", server["name"])
print("IP Address:", server["ip"])
print("Status:", server["status"])
print("Port:", server["port"])
```

Output:

```text
Server Name: web01
IP Address: 192.168.1.10
Status: running
Port: 8080
```

### Reading Nested JSON Data

Consider the following JSON file:

```json
{
  "application": {
    "name": "Inventory App",
    "environment": "production"
  },
  "database": {
    "host": "192.168.1.20",
    "port": 3306
  }
}
```

We can access nested values using multiple dictionary keys.

```python
import json

with open("config.json", "r") as file:
    config = json.load(file)

print("Application:", config["application"]["name"])
print("Environment:", config["application"]["environment"])
print("Database Host:", config["database"]["host"])
```

Output:

```text
Application: Inventory App
Environment: production
Database Host: 192.168.1.20
```

This approach is useful when working with application configuration files.

## 4. Writing JSON Files Using json.dump()

Python allows us to create JSON files from Python objects.

The `json.dump()` method writes Python data into a JSON file.

### Syntax

```python
json.dump(data, file)
```

### Example: Creating a JSON File

```python
import json

server = {
    "name": "web01",
    "ip": "192.168.1.10",
    "status": "running",
    "port": 8080
}

with open("server.json", "w") as file:
    json.dump(server, file)
```

After running the program, `server.json` contains:

```json
{"name": "web01", "ip": "192.168.1.10", "status": "running", "port": 8080}
```

### Writing Readable JSON

We can use the `indent` parameter to format JSON data.

```python
import json

server = {
    "name": "web01",
    "ip": "192.168.1.10",
    "status": "running",
    "port": 8080
}

with open("server.json", "w") as file:
    json.dump(server, file, indent=4)
```

Generated JSON:

```json
{
    "name": "web01",
    "ip": "192.168.1.10",
    "status": "running",
    "port": 8080
}
```

The `indent=4` option makes the JSON file easier to read.

### Writing Multiple Records

```python
import json

servers = [
    {
        "name": "web01",
        "status": "running"
    },
    {
        "name": "web02",
        "status": "stopped"
    },
    {
        "name": "db01",
        "status": "running"
    }
]

with open("servers.json", "w") as file:
    json.dump(servers, file, indent=4)
```

This creates a JSON array containing multiple server records.

## 5. Converting Python Objects to JSON Using json.dumps()

Python provides two commonly used methods for converting Python data into JSON.

- `json.dump()` writes JSON data directly into a file.
- `json.dumps()` converts Python data into a JSON-formatted string.

The `s` in `dumps` refers to a string.

### Example

```python
import json

server = {
    "name": "web01",
    "status": "running",
    "port": 8080
}

json_data = json.dumps(server, indent=4)

print(json_data)
```

Output:

```json
{
    "name": "web01",
    "status": "running",
    "port": 8080
}
```

Here, `json_data` is a Python string containing JSON-formatted text.

### Difference Between dump() and dumps()

| Method | Purpose |
|---|---|
| `json.dump()` | Writes JSON data into a file |
| `json.dumps()` | Converts Python data into a JSON string |

This distinction is important when working with files and APIs.

## 6. Converting JSON to Python Objects Using json.loads()

Python also provides methods to convert JSON data into Python objects.

- `json.load()` reads JSON data from a file.
- `json.loads()` converts a JSON-formatted string into Python objects.

### Example

```python
import json

json_data = '''
{
    "name": "web01",
    "status": "running",
    "port": 8080
}
'''

server = json.loads(json_data)

print(server)
print(server["name"])
print(server["status"])
```

Output:

```text
{'name': 'web01', 'status': 'running', 'port': 8080}
web01
running
```

Here:

- `json_data` contains JSON text.
- `json.loads()` converts that text into a Python dictionary.
- We can access the values using dictionary keys.

### Difference Between load() and loads()

| Method | Purpose |
|---|---|
| `json.load()` | Reads JSON from a file-like object |
| `json.loads()` | Reads JSON from a string |

These methods are commonly used when processing API responses and configuration data.

## 7. Updating and Managing JSON Data

After loading JSON data into Python, we can modify its values just like a normal dictionary or list.

### Example: Updating Server Information

Consider this JSON file:

```json
{
  "name": "web01",
  "status": "stopped",
  "port": 8080
}
```

We can update the server status using Python.

```python
import json

with open("server.json", "r") as file:
    server = json.load(file)

server["status"] = "running"

with open("server.json", "w") as file:
    json.dump(server, file, indent=4)

print("Server information updated")
```

Updated JSON:

```json
{
    "name": "web01",
    "status": "running",
    "port": 8080
}
```

### Adding a New Key

We can add a new key-value pair to the dictionary.

```python
server["environment"] = "production"
```

### Removing a Key

We can remove an existing key using `pop()`.

```python
server.pop("port", None)
```

The `None` default prevents an error if the key does not exist.

### Adding Data to a JSON Array

Suppose we have a list of servers:

```python
import json

with open("servers.json", "r") as file:
    servers = json.load(file)

servers.append({
    "name": "web03",
    "status": "running"
})

with open("servers.json", "w") as file:
    json.dump(servers, file, indent=4)
```

This adds a new server record to the list and writes the updated data back to the file.

**Important:** Opening a JSON file using `w` replaces its existing contents. Load the data, modify it, and then write the complete updated structure back. For important configuration files, consider creating a backup before changing them.

## 8. Handling JSON Parsing Errors

Sometimes a JSON file may contain invalid syntax.

For example:

```json
{
  "name": "web01",
  "status": "running",
}
```

The trailing comma makes this invalid JSON.

Python raises a `JSONDecodeError` when it cannot decode invalid JSON data.

### Example: Handling Invalid JSON

```python
import json

try:
    with open("server.json", "r") as file:
        server = json.load(file)

    print("Server:", server)

except json.JSONDecodeError as error:
    print("Invalid JSON format:", error)

except FileNotFoundError:
    print("Configuration file not found")

except OSError as error:
    print("File operation failed:", error)
```

Here:

- `JSONDecodeError` handles invalid JSON syntax.
- `FileNotFoundError` handles missing files.
- `OSError` handles other file-related operating system errors.

### Common JSON Errors

| Error | Reason |
|---|---|
| `JSONDecodeError` | Invalid JSON syntax |
| `FileNotFoundError` | JSON file does not exist |
| `PermissionError` | File access is not allowed |
| `KeyError` | Requested dictionary key does not exist |

For example, accessing a missing key can be handled using:

```python
server_name = server.get("name", "Unknown")
```

The `get()` method returns the default value if the key is unavailable.

Handling JSON errors helps prevent configuration-processing scripts from failing unexpectedly.

## 9. Introduction to YAML

**YAML (YAML Ain't Markup Language)** is a human-readable data format used to store configuration and structured information.

YAML is widely used in DevOps tools and infrastructure automation.

Common use cases include:

- Docker Compose configuration.
- Kubernetes manifests.
- Ansible playbooks.
- CI/CD pipeline definitions.
- Application configuration.

### Example of YAML Data

```yaml
server:
  name: web01
  ip: 192.168.1.10
  status: running
  port: 8080
```

YAML uses indentation to represent relationships between data.

Unlike JSON, YAML is designed to be easy for humans to read and edit.

### JSON vs YAML

**JSON Example:**

```json
{
  "server": {
    "name": "web01",
    "status": "running",
    "port": 8080
  }
}
```

**YAML Example:**

```yaml
server:
  name: web01
  status: running
  port: 8080
```

Both examples represent the same basic information.

YAML is often preferred for configuration files because its syntax is more compact and readable.

## 10. Understanding YAML Syntax and Data Structures

YAML supports several data structures.

### 1. Key-Value Pairs

YAML stores information using key-value pairs.

```yaml
name: web01
status: running
port: 8080
```

Here:

- `name` is a key.
- `web01` is its value.
- `status` and `port` are additional keys.

### 2. Lists

A list contains multiple values.

Each list item begins with a hyphen.

```yaml
servers:
  - web01
  - web02
  - db01
```

### 3. Nested Objects

We can organize related information using indentation.

```yaml
application:
  name: Inventory App
  environment: production

database:
  host: 192.168.1.20
  port: 3306
```

### 4. Lists of Objects

YAML also supports lists containing multiple objects.

```yaml
servers:
  - name: web01
    status: running

  - name: web02
    status: stopped

  - name: db01
    status: running
```

Each list item represents a server with its own properties.

### 5. Boolean and Null Values

```yaml
application:
  enabled: true
  maintenance: false
  description: null
```

YAML supports boolean and null values.

For predictable configuration, use `true`, `false`, and `null` consistently.

### 6. Comments

YAML supports comments using the `#` symbol.

```yaml
# Application configuration

server:
  name: web01
  port: 8080
```

Comments help explain configuration values.

### Important YAML Rules

- Indentation defines the structure.
- Use spaces instead of tabs.
- Keep indentation consistent.
- Use a colon to separate keys and values.
- Use a hyphen to define list items.
- Use `#` for comments.
- Quote strings when needed to avoid ambiguous values.

Incorrect indentation can change the meaning of YAML data or make the file invalid.

## 11. Installing PyYAML

Python provides built-in support for JSON, but YAML requires an external package.

A commonly used Python library for YAML is **PyYAML**.

We can install it using `pip`.

### Step 1: Activate the Virtual Environment

```bash
source venv/bin/activate
```

If you are using a different project environment, activate that environment instead.

### Step 2: Install PyYAML

```bash
python -m pip install PyYAML
```

### Step 3: Verify Installation

```bash
python -m pip show PyYAML
```

Example output:

```text
Name: PyYAML
Version: 6.0.2
Summary: YAML parser and emitter for Python
```

The version may differ depending on the installed release.

### Step 4: Import the Library

```python
import yaml

print("PyYAML is installed successfully")
```

Output:

```text
PyYAML is installed successfully
```

**Important:** The package name used with pip is `PyYAML`, but the module imported in Python is `yaml`.

## 12. Reading YAML Files Using yaml.safe_load()

PyYAML provides `yaml.safe_load()` to read YAML data and convert it into Python objects.

It supports common YAML data types without constructing arbitrary Python objects.

### Step 1: Create a YAML File

Create `server.yaml`.

```yaml
server:
  name: web01
  ip: 192.168.1.10
  status: running
  port: 8080
```

### Step 2: Read the YAML File

```python
import yaml

with open("server.yaml", "r") as file:
    server = yaml.safe_load(file)

print(server)
```

Output:

```text
{'server': {'name': 'web01', 'ip': '192.168.1.10', 'status': 'running', 'port': 8080}}
```

The YAML content is converted into Python dictionaries.

### Accessing Individual Values

```python
import yaml

with open("server.yaml", "r") as file:
    server = yaml.safe_load(file)

print("Server Name:", server["server"]["name"])
print("IP Address:", server["server"]["ip"])
print("Status:", server["server"]["status"])
print("Port:", server["server"]["port"])
```

Output:

```text
Server Name: web01
IP Address: 192.168.1.10
Status: running
Port: 8080
```

### Reading YAML Lists

Consider this YAML file:

```yaml
servers:
  - web01
  - web02
  - db01
```

Python code:

```python
import yaml

with open("servers.yaml", "r") as file:
    data = yaml.safe_load(file)

for server in data["servers"]:
    print(server)
```

Output:

```text
web01
web02
db01
```

### Why Use safe_load()?

PyYAML provides different loading methods.

`yaml.safe_load()` is preferred for ordinary configuration files because it avoids constructing arbitrary Python objects from YAML tags.

Do not use `yaml.load()` with an unsafe loader on untrusted YAML content.

## 13. Writing YAML Files Using yaml.safe_dump()

PyYAML provides `yaml.safe_dump()` to convert Python objects into YAML-formatted data.

### Example: Creating a YAML File

```python
import yaml

server = {
    "name": "web01",
    "ip": "192.168.1.10",
    "status": "running",
    "port": 8080
}

with open("server.yaml", "w") as file:
    yaml.safe_dump(server, file)
```

Generated YAML:

```yaml
ip: 192.168.1.10
name: web01
port: 8080
status: running
```

The key order may depend on the library settings and version.

### Writing Readable YAML

We can use the `sort_keys` and `default_flow_style` options.

```python
import yaml

server = {
    "name": "web01",
    "ip": "192.168.1.10",
    "status": "running",
    "port": 8080
}

with open("server.yaml", "w") as file:
    yaml.safe_dump(
        server,
        file,
        sort_keys=False,
        default_flow_style=False
    )
```

Generated YAML:

```yaml
name: web01
ip: 192.168.1.10
status: running
port: 8080
```

Here:

- `sort_keys=False` preserves the dictionary's insertion order.
- `default_flow_style=False` uses the familiar block-style YAML format.

### Writing Lists into YAML

```python
import yaml

servers = {
    "servers": [
        "web01",
        "web02",
        "db01"
    ]
}

with open("servers.yaml", "w") as file:
    yaml.safe_dump(servers, file, sort_keys=False)
```

Generated YAML:

```yaml
servers:
- web01
- web02
- db01
```

PyYAML converts Python dictionaries and lists into YAML structures.

## 14. Converting Between JSON, YAML and Python Data

Python allows us to work with JSON and YAML using Python dictionaries, lists, and other data types.

This makes it possible to convert data between these formats.

### Understanding the Conversion

```mermaid
flowchart TD
    A["JSON Data"] --> B["Python Objects"]
    C["YAML Data"] --> B
    B --> D["JSON Output"]
    B --> E["YAML Output"]
```

### Example: JSON to YAML

Suppose we have a JSON file named `server.json`.

```json
{
  "name": "web01",
  "status": "running",
  "port": 8080
}
```

Python program:

```python
import json
import yaml

with open("server.json", "r") as file:
    data = json.load(file)

with open("server.yaml", "w") as file:
    yaml.safe_dump(data, file, sort_keys=False)

print("JSON converted to YAML")
```

Generated `server.yaml`:

```yaml
name: web01
status: running
port: 8080
```

### Example: YAML to JSON

Now convert YAML back into JSON.

```python
import json
import yaml

with open("server.yaml", "r") as file:
    data = yaml.safe_load(file)

with open("server.json", "w") as file:
    json.dump(data, file, indent=4)

print("YAML converted to JSON")
```

Generated JSON:

```json
{
    "name": "web01",
    "status": "running",
    "port": 8080
}
```

### Important Difference

JSON and YAML support similar data structures, but they do not represent every possible value in exactly the same way.

For example, YAML supports additional data types and syntax.

When converting between formats, verify that values such as dates, nulls, and strings retain the meaning your application expects.

For ordinary configuration data containing strings, numbers, booleans, lists, and dictionaries, conversion is straightforward.

## 15. Practical Example: Managing Application Configuration Using JSON and YAML

Now let's create a small configuration management program.

The program will:

- Read application configuration from a YAML file.
- Display server and database information.
- Update the application environment.
- Save the updated configuration.
- Generate a JSON copy of the configuration.

### Step 1: Create the Project Structure

```text
config-manager/
│
├── main.py
├── config.yaml
├── requirements.txt
└── .gitignore
```

### Step 2: Create a Virtual Environment

```bash
python3 -m venv venv

source venv/bin/activate
```

### Step 3: Install PyYAML

```bash
python -m pip install PyYAML
```

Save the dependency:

```bash
python -m pip freeze > requirements.txt
```

### Step 4: Create config.yaml

```yaml
application:
  name: Inventory App
  environment: development
  version: 1.0

server:
  host: 192.168.1.10
  port: 8080

database:
  host: 192.168.1.20
  port: 3306
  name: inventory_db
```

This file contains application, server, and database configuration.

### Step 5: Create main.py

```python
import json
import yaml

from pathlib import Path


config_file = Path("config.yaml")
json_file = Path("config.json")


def load_config():

    try:
        with config_file.open("r") as file:
            config = yaml.safe_load(file)

        if not isinstance(config, dict):
            raise ValueError("Configuration must contain a YAML mapping")

        return config

    except FileNotFoundError:
        print("Error: Configuration file not found")

    except yaml.YAMLError as error:
        print("Invalid YAML configuration:", error)

    except OSError as error:
        print("Unable to read configuration:", error)

    return None


def display_config(config):

    print("\nAPPLICATION CONFIGURATION")
    print("----------------------------")

    print("Application:", config["application"]["name"])
    print("Environment:", config["application"]["environment"])
    print("Version:", config["application"]["version"])

    print("\nSERVER CONFIGURATION")
    print("Host:", config["server"]["host"])
    print("Port:", config["server"]["port"])

    print("\nDATABASE CONFIGURATION")
    print("Host:", config["database"]["host"])
    print("Port:", config["database"]["port"])
    print("Database:", config["database"]["name"])


def update_environment(config):

    config["application"]["environment"] = "production"

    with config_file.open("w") as file:
        yaml.safe_dump(
            config,
            file,
            sort_keys=False
        )

    print("\nApplication environment updated")


def generate_json(config):

    with json_file.open("w") as file:
        json.dump(config, file, indent=4)

    print("JSON configuration generated")


def main():

    config = load_config()

    if config is None:
        return

    display_config(config)

    update_environment(config)

    generate_json(config)


if __name__ == "__main__":
    main()
```

### Step 6: Run the Program

```bash
python main.py
```

Example output:

```text
APPLICATION CONFIGURATION
----------------------------
Application: Inventory App
Environment: development
Version: 1.0

SERVER CONFIGURATION
Host: 192.168.1.10
Port: 8080

DATABASE CONFIGURATION
Host: 192.168.1.20
Port: 3306
Database: inventory_db

Application environment updated
JSON configuration generated
```

### Step 7: Check the Updated YAML File

```bash
cat config.yaml
```

Updated configuration:

```yaml
application:
  name: Inventory App
  environment: production
  version: 1.0
server:
  host: 192.168.1.10
  port: 8080
database:
  host: 192.168.1.20
  port: 3306
  name: inventory_db
```

### Step 8: Check the Generated JSON File

```bash
cat config.json
```

Generated JSON:

```json
{
    "application": {
        "name": "Inventory App",
        "environment": "production",
        "version": 1.0
    },
    "server": {
        "host": "192.168.1.10",
        "port": 8080
    },
    "database": {
        "host": "192.168.1.20",
        "port": 3306,
        "name": "inventory_db"
    }
}
```

### Understanding the Project Workflow

```mermaid
flowchart TD
    A["Start Application"] --> B["Read YAML Configuration"]
    B --> C{"Configuration Valid?"}
    C -->|No| D["Handle Configuration Error"]
    D --> E["Stop"]
    C -->|Yes| F["Display Configuration"]
    F --> G["Update Environment"]
    G --> H["Save Updated YAML"]
    H --> I["Generate JSON File"]
    I --> J["Complete"]
```

### Important Notes

- This is a basic configuration management example.
- It modifies a local YAML file and generates a JSON copy.
- It does not connect to an actual database or server.
- In production, validate required configuration keys and value types before using them.
- Never store passwords, API keys, or other secrets directly in configuration files committed to GitHub. Use environment variables or a secrets management system.

## Key Takeaways

- Understand what JSON is and where it is used.
- Identify JSON objects, arrays, strings, numbers, booleans, and null values.
- Read JSON files using `json.load()`.
- Write JSON files using `json.dump()`.
- Convert Python objects into JSON strings using `json.dumps()`.
- Convert JSON strings into Python objects using `json.loads()`.
- Update and manage JSON data using Python dictionaries and lists.
- Handle invalid JSON using `JSONDecodeError`.
- Understand YAML syntax, indentation, lists, and nested structures.
- Install and use PyYAML for YAML processing.
- Read YAML files using `yaml.safe_load()`.
- Write YAML files using `yaml.safe_dump()`.
- Convert data between JSON, YAML, and Python objects.
- Build a basic application configuration management program.

JSON and YAML are important configuration formats in DevOps. Python makes it easier to read, update, validate, and generate these files for automation and application management.
