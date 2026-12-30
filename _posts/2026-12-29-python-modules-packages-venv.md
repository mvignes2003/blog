---
layout: post
title: "Modules, Packages & Virtual Environments"
date: 2026-12-29 10:20:00 +0000
categories: [DevOps, Bash & Python Scripting]
tags: [python, modules, packages, venv]
mermaid: true
---

## 1. Introduction to Python Modules

As Python projects grow, keeping all the code inside a single file becomes difficult to manage.

Imagine building a server monitoring application. It may contain separate logic for:

- Checking server health.
- Processing log files.
- Managing configuration.
- Generating reports.

Instead of writing everything in one file, we can divide the code into smaller reusable files.

A **module** is a Python file containing code such as functions, variables, and classes that can be imported and reused in another Python file.

For example:

```text
project/
│
├── main.py
├── server.py
└── monitoring.py
```

Here:

- `main.py` is the main program.
- `server.py` contains server-related functions.
- `monitoring.py` contains monitoring-related functions.

This makes projects easier to organize, reuse, and maintain.

## 2. Built-in Modules

Python provides many built-in modules that help us perform common tasks without writing everything from scratch.

Some commonly used modules are:

| Module | Purpose |
|---|---|
| `os` | Interacting with the operating system |
| `sys` | Working with Python interpreter settings |
| `platform` | Getting operating system information |
| `datetime` | Working with dates and times |
| `math` | Mathematical operations |
| `json` | Processing JSON data |
| `shutil` | File and directory operations |
| `subprocess` | Running external commands and programs |

These modules are especially useful for system administration and DevOps automation.

### Example: Using the platform Module

```python
import platform

print("System:", platform.system())
print("Release:", platform.release())
print("Architecture:", platform.machine())
```

Example output on a Linux system:

```text
System: Linux
Release: 6.8.0
Architecture: x86_64
```

The actual output depends on the machine where the program runs.

### Example: Using the datetime Module

```python
from datetime import datetime

current_time = datetime.now()

print("Current Date and Time:", current_time)
```

Example output:

```text
Current Date and Time: 2026-12-29 10:30:00.123456
```

The displayed date and time will depend on the system clock.

Built-in modules help us perform common operations without installing additional packages.

## 3. Importing Modules Using import

The `import` keyword allows us to use code from another module.

Syntax:

```python
import module_name
```

### Importing a Module

```python
import math

result = math.sqrt(64)

print(result)
```

Output:

```text
8.0
```

Here:

- `import math` loads the math module.
- `math.sqrt()` calls the square-root function.
- `64` is passed as the input value.

### Importing Multiple Modules

We can import multiple modules in a single Python file.

```python
import os
import platform
import datetime

print("Current Directory:", os.getcwd())
print("Operating System:", platform.system())
print("Current Time:", datetime.datetime.now())
```

Example output:

```text
Current Directory: /home/user/python-project
Operating System: Linux
Current Time: 2026-12-29 10:30:00
```

### Using an Alias

We can give a shorter name to a module using the `as` keyword.

```python
import datetime as dt

current_time = dt.datetime.now()

print(current_time)
```

Here, `dt` is an alias for the `datetime` module.

Aliases are useful when working with module names that are long or frequently used.

## 4. Importing Specific Functions Using from

Sometimes we only need one function or a few specific items from a module.

Instead of importing the entire module, we can import the required function using `from`.

Syntax:

```python
from module_name import function_name
```

### Importing One Function

```python
from math import sqrt

result = sqrt(81)

print(result)
```

Output:

```text
9.0
```

Here, we can directly call `sqrt()` without writing `math.sqrt()`.

### Importing Multiple Functions

```python
from math import sqrt, factorial

print(sqrt(100))
print(factorial(5))
```

Output:

```text
10.0
120
```

### Using an Alias for a Function

```python
from math import factorial as fact

print(fact(5))
```

Output:

```text
120
```

### Difference Between import and from

| Syntax | Usage |
|---|---|
| `import math` | Imports the module |
| `from math import sqrt` | Imports a specific function |
| `import math as m` | Imports a module with an alias |
| `from math import sqrt as square_root` | Imports a function with an alias |

**Best Practice:** Prefer explicit imports. Avoid `from module import *` because it can make it difficult to identify where names came from and may cause naming conflicts.

## 5. Creating Custom Python Modules

Python allows us to create our own modules.

Any Python file can be imported as a module when it is available through Python's import system.

Let's create a simple project with two files.

### Project Structure

```text
python-project/
│
├── main.py
└── server.py
```

### Step 1: Create server.py

```python
def check_server(server_name):
    print(f"Checking server: {server_name}")


def server_status():
    return "running"
```

This file contains two functions.

### Step 2: Create main.py

```python
import server

server.check_server("web01")

status = server.server_status()

print("Server Status:", status)
```

### Step 3: Run the Program

```bash
python3 main.py
```

Output:

```text
Checking server: web01
Server Status: running
```

Here, `main.py` imports the `server` module and reuses its functions.

### Importing a Specific Function from a Custom Module

We can also import only the required function.

```python
from server import check_server

check_server("web01")
```

Output:

```text
Checking server: web01
```

This approach helps separate application logic into reusable files.

## 6. Understanding __name__ and __main__

Python provides a special variable called `__name__`.

Its value depends on how a Python file is executed.

- When a file is executed directly, `__name__` is set to `"__main__"`.
- When a file is imported as a module, `__name__` is usually set to that module's name.

This allows us to write code that should execute only when a file is run directly.

### Example

Update `server.py`:

```python
def check_server(server_name):
    print(f"Checking server: {server_name}")


def server_status():
    return "running"


if __name__ == "__main__":
    check_server("web01")
    print("Server Status:", server_status())
```

### Running server.py Directly

```bash
python3 server.py
```

Output:

```text
Checking server: web01
Server Status: running
```

Because the file is executed directly, the condition is true.

### Importing server.py from main.py

Create `main.py`:

```python
import server

server.check_server("db01")
```

Run:

```bash
python3 main.py
```

Output:

```text
Checking server: db01
```

The code inside the `if __name__ == "__main__":` block does not execute during this import.

**Why is this useful?**

It allows us to reuse functions from a module without automatically executing its standalone program code.

This is a common practice when organizing Python applications.

## 7. Introduction to Python Packages

A Python package is a way to organize related Python modules inside directories.

As projects grow, keeping every module in one directory can become difficult.

Packages help group related modules together.

For example:

```text
devops_project/
│
├── main.py
│
└── monitoring/
    ├── __init__.py
    ├── server.py
    └── logs.py
```

Here:

- `monitoring` is a package directory.
- `server.py` is a module for server-related operations.
- `logs.py` is a module for log-related operations.
- `__init__.py` marks the directory as a regular Python package and can contain package initialization code.

Modern Python also supports namespace packages without `__init__.py`, but we will use the regular package structure in this example.

Packages make large Python projects easier to organize and maintain.

## 8. Creating and Importing Packages

Let's create a simple monitoring package.

### Step 1: Create the Project Structure

```text
devops_project/
│
├── main.py
│
└── monitoring/
    ├── __init__.py
    ├── server.py
    └── logs.py
```

Create the directories and files:

```bash
mkdir -p devops_project/monitoring

touch devops_project/main.py
touch devops_project/monitoring/__init__.py
touch devops_project/monitoring/server.py
touch devops_project/monitoring/logs.py
```

### Step 2: Add Code to server.py

```python
def check_server():
    print("Checking server health")


def get_server_status():
    return "running"
```

### Step 3: Add Code to logs.py

```python
def check_logs():
    print("Checking application logs")


def get_log_status():
    return "No critical errors found"
```

### Step 4: Add Code to main.py

```python
from monitoring import server, logs

server.check_server()

print("Server Status:", server.get_server_status())

logs.check_logs()

print("Log Status:", logs.get_log_status())
```

### Step 5: Run the Program

From the `devops_project` directory:

```bash
python3 main.py
```

Output:

```text
Checking server health
Server Status: running
Checking application logs
Log Status: No critical errors found
```

Here, `main.py` imports two modules from the `monitoring` package.

This structure becomes useful when a project contains multiple features.

## 9. Installing External Packages Using pip

Python includes many built-in modules, but sometimes we need additional functionality.

For example:

- `requests` for making HTTP requests.
- `boto3` for interacting with AWS services.
- `PyYAML` for processing YAML files.
- `Flask` for building web applications.

These are external packages that can be installed using `pip`.

**pip** is Python's package installer. It downloads and installs Python packages and their dependencies.

### Checking pip

On Ubuntu, use:

```bash
python3 -m pip --version
```

Example output:

```text
pip 24.0 from /usr/lib/python3/dist-packages/pip (python 3.12)
```

The version and installation path may differ.

### Installing a Package

For example, install the `requests` package:

```bash
python3 -m pip install requests
```

The command downloads and installs the package if the installation environment allows it.

### Checking an Installed Package

```bash
python3 -m pip show requests
```

This displays information such as:

- Package name.
- Version.
- Installation location.
- Dependencies.

### Listing Installed Packages

```bash
python3 -m pip list
```

This displays the packages installed in the current Python environment.

### Uninstalling a Package

```bash
python3 -m pip uninstall requests
```

pip asks for confirmation before removing the package.

**Important:** On modern Ubuntu systems, Python packages managed by the operating system may be protected from global pip installations under PEP 668. Use a virtual environment for project-specific packages instead of forcing installation with `--break-system-packages`.

## 10. Understanding Python Virtual Environments

A virtual environment is an isolated Python environment created for a particular project.

It allows each project to maintain its own installed packages and dependencies.

### Why Do We Need Virtual Environments?

Imagine two Python projects:

**Project A**

```text
requests 2.31.0
```

**Project B**

```text
requests 2.32.0
```

Both projects require different versions of the same package.

If we install all packages globally, managing these versions can become difficult.

A virtual environment solves this problem by keeping project dependencies separate.

### Without a Virtual Environment

```text
System Python
    |
    ├── Project A packages
    ├── Project B packages
    └── Project C packages
```

Different projects may depend on conflicting package versions.

### With Virtual Environments

```mermaid
flowchart TD
    A["Python Installation"] --> B["Project A"]
    A --> C["Project B"]
    A --> D["Project C"]

    B --> E["Virtual Environment A"]
    C --> F["Virtual Environment B"]
    D --> G["Virtual Environment C"]

    E --> H["Project A Dependencies"]
    F --> I["Project B Dependencies"]
    G --> J["Project C Dependencies"]
```

Each project can manage its own dependencies independently.

### Benefits of Virtual Environments

- Prevent package conflicts between projects.
- Maintain different package versions.
- Keep project dependencies isolated.
- Make projects easier to reproduce.
- Avoid unnecessary global package installations.

Virtual environments are especially useful when developing Python automation tools and deployment scripts.

## 11. Creating Virtual Environments Using venv

Python provides the built-in `venv` module to create virtual environments.

Let's create a virtual environment for a project on Ubuntu.

### Step 1: Create a Project Directory

```bash
mkdir python-project
cd python-project
```

### Step 2: Install venv Support

On Ubuntu, install the appropriate package if it is not already available:

```bash
sudo apt update

sudo apt install python3-venv
```

### Step 3: Create a Virtual Environment

```bash
python3 -m venv venv
```

Here:

- `python3` runs the Python interpreter.
- `-m venv` runs the built-in virtual environment module.
- The final `venv` is the directory name for the environment.

### Step 4: Check the Project Structure

```text
python-project/
│
└── venv/
    ├── bin/
    ├── include/
    ├── lib/
    └── pyvenv.cfg
```

The virtual environment directory contains its own Python executable, package installation location, and configuration.

You do not need to manually modify these internal files.

## 12. Activating and Deactivating Virtual Environments

After creating a virtual environment, we need to activate it before installing or using project-specific packages.

### Activating on Ubuntu/Linux

From the project directory:

```bash
source venv/bin/activate
```

After activation, the terminal prompt usually displays the environment name.

Example:

```text
(venv) user@ubuntu:~/python-project$
```

The `(venv)` prefix indicates that the virtual environment is active.

### Checking Python Location

```bash
which python
```

Example output:

```text
/home/user/python-project/venv/bin/python
```

This shows that the active Python executable belongs to the virtual environment.

You can also check its version:

```bash
python --version
```

### Deactivating the Virtual Environment

When you finish working, run:

```bash
deactivate
```

The `(venv)` prefix disappears from the terminal prompt.

The terminal returns to its previous Python environment.

**Important:** Activating a virtual environment changes the environment used by the current shell session. It does not modify the system-wide Python installation.

## 13. Installing Packages Inside Virtual Environments

Once the virtual environment is activated, we can install packages specifically for that project.

### Step 1: Activate the Environment

```bash
source venv/bin/activate
```

### Step 2: Install a Package

```bash
python -m pip install requests
```

Here, `python -m pip` uses pip associated with the active Python interpreter.

### Step 3: Check Installed Packages

```bash
python -m pip list
```

Example output:

```text
Package    Version
---------- -------
pip        24.0
requests   2.32.0
```

Other packages may also be listed depending on the environment.

### Step 4: Verify the Package

Create a file named `test_requests.py`:

```python
import requests

print("Requests version:", requests.__version__)
```

Run:

```bash
python test_requests.py
```

Example output:

```text
Requests version: 2.32.0
```

The exact version depends on the installed package.

### Understanding Package Isolation

Suppose we install `requests` inside Project A's virtual environment.

That installation does not automatically make the package available in Project B's separate virtual environment.

Each project manages its own installed packages.

## 14. Managing Dependencies Using requirements.txt

A dependency is an external package that a Python project needs to work correctly.

For example, an application may require:

- `requests` for API communication.
- `PyYAML` for reading YAML configuration.
- `boto3` for AWS automation.

When another developer or server needs to run the same project, they need to know which packages are required.

Python projects commonly use a file called `requirements.txt` to list dependencies.

### Step 1: Activate the Virtual Environment

```bash
source venv/bin/activate
```

### Step 2: Install Project Dependencies

```bash
python -m pip install requests PyYAML
```

### Step 3: Generate requirements.txt

```bash
python -m pip freeze > requirements.txt
```

This command writes installed package versions into `requirements.txt`.

Example:

```text
certifi==2026.2.25
charset-normalizer==3.4.2
idna==3.10
PyYAML==6.0.2
requests==2.32.0
urllib3==2.4.0
```

The exact versions and dependencies depend on the installed packages.

### Understanding the File

```text
requests==2.32.0
PyYAML==6.0.2
```

The `==` operator specifies an exact package version.

This helps maintain consistent package versions across environments.

### Installing Dependencies from requirements.txt

On another machine or in a fresh virtual environment:

```bash
python -m pip install -r requirements.txt
```

pip reads the file and installs the listed packages.

### Removing a Package from the Environment

For example:

```bash
python -m pip uninstall requests
```

If you want to update the dependency file after changing installed packages:

```bash
python -m pip freeze > requirements.txt
```

**Important:** `pip freeze` records packages currently installed in the environment, including transitive dependencies. For larger applications, teams may choose to maintain a deliberate list of direct dependencies and use a lock-file workflow for reproducibility.

### Recommended Project Structure

```text
python-project/
│
├── main.py
├── requirements.txt
├── README.md
├── .gitignore
│
└── venv/
```

The `venv/` directory should generally not be committed to GitHub because it contains environment-specific files and can be recreated using the dependency file.

Example `.gitignore`:

```gitignore
venv/
__pycache__/
*.pyc
.env
```

## 15. Practical Example: Creating a Python Project with Modules and Virtual Environment

Now let's create a small Python project that uses:

- Custom modules.
- A Python package.
- An external package.
- A virtual environment.
- A requirements file.

We will build a simple server monitoring application.

### Step 1: Create the Project Directory

```bash
mkdir devops-monitor
cd devops-monitor
```

### Step 2: Create a Virtual Environment

```bash
python3 -m venv venv
```

Activate it:

```bash
source venv/bin/activate
```

### Step 3: Install an External Package

```bash
python -m pip install requests
```

We will use `requests` to make an HTTP request to a website.

### Step 4: Create the Project Structure

```text
devops-monitor/
│
├── main.py
├── requirements.txt
├── .gitignore
│
└── monitoring/
    ├── __init__.py
    ├── server.py
    └── website.py
```

Create the required files:

```bash
mkdir monitoring

touch main.py
touch monitoring/__init__.py
touch monitoring/server.py
touch monitoring/website.py
touch .gitignore
```

### Step 5: Add Code to server.py

```python
def check_server(server_name, status):
    if status == "running":
        return f"{server_name}: Server is running"

    return f"{server_name}: Server is stopped"
```

This function receives a server name and its status, then returns a message.

### Step 6: Add Code to website.py

```python
import requests


def check_website(url):
    try:
        response = requests.get(url, timeout=5)

        if response.status_code == 200:
            return f"{url}: Website is available"

        return f"{url}: HTTP Status {response.status_code}"

    except requests.RequestException as error:
        return f"{url}: Connection failed - {error}"
```

This function:

- Sends an HTTP GET request to the given URL.
- Waits up to five seconds for the request.
- Checks the HTTP response status.
- Handles request-related errors.

A successful HTTP response with status code 200 indicates that the server returned a successful response. It does not necessarily prove that every part of the application is healthy.

### Step 7: Add Code to main.py

```python
from monitoring.server import check_server
from monitoring.website import check_website


# Server information
server_name = "web01"
server_status = "running"

print("SERVER MONITORING")
print("-------------------------")

# Check server status
print(check_server(server_name, server_status))

# Check website availability
website_url = "https://example.com"

print(check_website(website_url))

print("-------------------------")
print("Monitoring completed")
```

### Step 8: Create requirements.txt

Run:

```bash
python -m pip freeze > requirements.txt
```

This records the installed dependencies.

### Step 9: Update .gitignore

Add:

```gitignore
venv/
__pycache__/
*.pyc
.env
```

### Step 10: Run the Project

Make sure the virtual environment is active.

```bash
python main.py
```

Example output when the website responds successfully:

```text
SERVER MONITORING
-------------------------
web01: Server is running
https://example.com: Website is available
-------------------------
Monitoring completed
```

The website result depends on network connectivity and the actual HTTP response.

### Step 11: Recreate the Environment

Imagine another developer downloads this project from GitHub.

They can recreate the environment using the following commands:

```bash
cd devops-monitor

python3 -m venv venv

source venv/bin/activate

python -m pip install -r requirements.txt

python main.py
```

The project dependencies are installed into the new virtual environment.

### Understanding the Project Workflow

```mermaid
flowchart TD
    A["Create Python Project"] --> B["Create Virtual Environment"]
    B --> C["Activate Environment"]
    C --> D["Install Dependencies"]
    D --> E["Create Modules and Package"]
    E --> F["Write Main Program"]
    F --> G["Generate requirements.txt"]
    G --> H["Run Application"]
    H --> I["Share Project"]
    I --> J["Install Dependencies on Another Machine"]
    J --> K["Run Application"]
```

This approach helps developers organize Python projects and maintain consistent dependencies across different environments.

**Note:** The server status in this example is manually provided. The website availability check performs a real HTTP request, but it does not measure CPU, RAM, disk usage, or the health of the actual server infrastructure.

## Key Takeaways

- Understand how Python modules organize reusable code.
- Use built-in modules such as `os`, `sys`, `platform`, and `datetime`.
- Import complete modules or specific functions using `import` and `from`.
- Create custom modules and reuse their functions.
- Understand the purpose of `__name__` and `__main__`.
- Organize related modules using Python packages.
- Install and manage external packages using `pip`.
- Understand why virtual environments are important.
- Create and activate virtual environments using `venv`.
- Install project-specific dependencies inside virtual environments.
- Manage dependencies using `requirements.txt`.
- Exclude virtual environment files from Git repositories.
- Build an organized Python project using modules, packages, and isolated dependencies.

Python modules, packages, and virtual environments help us build organized and maintainable automation projects. They are important when developing scripts that need to run consistently across development machines and production environments.
