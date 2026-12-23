---
layout: post
title: "Git Installation and Configuration"
date: 2026-12-23 12:05:00 +0000
categories: [DevOps, Git & GitHub]
tags: [git, installation, config]
mermaid: true
---

## 1. Introduction

Before working with Git, we need to install it and configure the basic user information.

Git configuration helps identify who creates commits in a repository.

In this article, we will install Git on Ubuntu and Windows, verify the installation, and configure the required settings.

## 2. Git Installation on Ubuntu

Git can be installed on Ubuntu using the APT package manager.

### Step 1: Update Package Information

```bash
sudo apt update
```

This updates the local package information from the configured software repositories.

### Step 2: Install Git

```bash
sudo apt install git -y
```

Here:

- `apt install`: Installs a software package.
- `git`: Name of the package.
- `-y`: Automatically confirms installation prompts.

### Step 3: Verify Installation

```bash
git --version
```

Example output:

```text
git version 2.x.x
```

The installed version depends on the Ubuntu release and available package repositories.

If a Git version is displayed, Git is installed successfully.

## 3. Git Installation on Windows

Git can also be installed on Windows using Git for Windows.

Git for Windows provides:

- Git command-line tools.
- Git Bash terminal.
- Git GUI.
- Integration with Windows development tools.

### Installation Steps

1. Visit the official Git website.
2. Download the Git for Windows installer.
3. Run the downloaded installer.
4. Follow the installation instructions.
5. Complete the installation using the appropriate options.
6. Open Git Bash or Windows Terminal.
7. Verify the installation.

Official website:

https://git-scm.com/downloads/win

### Verify Git on Windows

Open Git Bash and run:

```bash
git --version
```

Example output:

```text
git version 2.x.x.windows.1
```

The displayed version depends on the installed release.

**Note:** Git Bash provides a Bash-like terminal environment on Windows. It is useful for practicing Git commands.

## 4. Git Installation on Other Linux Distributions

Git is available through the package managers of many Linux distributions.

### Debian and Ubuntu

```bash
sudo apt install git
```

### Fedora

```bash
sudo dnf install git
```

### RHEL and Compatible Distributions

```bash
sudo dnf install git
```

The exact package manager and available Git version may vary by distribution.

## 5. Git Initial Configuration

After installing Git, configure your username and email address.

Git uses this information as the author and committer identity in commits.

### Step 1: Configure Username

```bash
git config --global user.name "Your Name"
```

Replace `Your Name` with your preferred Git author name.

Example:

```bash
git config --global user.name "Vignesh M"
```

### Step 2: Configure Email

```bash
git config --global user.email "your-email@example.com"
```

Use an email address associated with your GitHub account if you want your commits to be linked to that account.

Example:

```bash
git config --global user.email "your-email@example.com"
```

You can also use a GitHub-provided private email address if you prefer not to expose your personal email in commits.

**Important:** Git author information is not the same as GitHub authentication. Configuring a username and email does not log you into GitHub.

## 6. Understanding Global and Local Configuration

Git supports different configuration levels.

The two commonly used levels are:

### 6.1 Global Configuration

Global configuration applies to all repositories for the current operating system user.

Example:

```bash
git config --global user.name "Vignesh M"
git config --global user.email "your-email@example.com"
```

Use global configuration when you want the same identity across your projects.

### 6.2 Local Configuration

Local configuration applies only to the current Git repository.

First, move into a Git repository:

```bash
cd my-project
```

Then configure the repository-specific identity:

```bash
git config --local user.name "Project Developer"
git config --local user.email "developer@example.com"
```

Local settings take priority over global settings for the same configuration key.

### Global vs Local Configuration

| Feature | Global | Local |
|---|---|---|
| Scope | All repositories for current user | One repository |
| Command Option | `--global` | `--local` |
| Configuration File | `~/.gitconfig` | `.git/config` |
| Common Usage | Personal default identity | Project-specific identity |

**Note:** Local configuration requires the current directory to belong to a Git repository.

## 7. View Git Configuration

After configuring Git, verify the settings.

### View All Configuration Values

```bash
git config --list
```

This displays the configuration values Git currently reads.

### View Username

```bash
git config user.name
```

### View Email

```bash
git config user.email
```

### View Global Configuration

```bash
git config --global --list
```

### View Local Configuration

```bash
git config --local --list
```

The local command must be executed inside a Git repository.

## 8. Configure the Default Branch Name

When creating a new repository, Git traditionally used `master` as the initial branch name.

Many modern projects use `main`.

You can configure Git to use `main` as the default initial branch name:

```bash
git config --global init.defaultBranch main
```

Verify the setting:

```bash
git config --global init.defaultBranch
```

Example output:

```text
main
```

This setting affects newly initialized repositories. It does not automatically rename branches in existing repositories.

## 9. Git Configuration File Locations

Git stores configuration in different locations depending on the configuration level.

### System Configuration

Applies to all users on the system.

Common location on Linux:

```text
/etc/gitconfig
```

### Global Configuration

Applies to the current operating system user.

Common location:

```text
~/.gitconfig
```

### Local Configuration

Applies to a particular repository.

Location:

```text
my-project/.git/config
```

### Configuration Priority

When the same setting exists at multiple levels, the more specific configuration takes precedence.

```mermaid
flowchart TD
    A[Git Configuration] --> B[System Configuration]
    A --> C[Global Configuration]
    A --> D[Local Configuration]
    B --> E[All Users]
    C --> F[Current User Repositories]
    D --> G[Current Repository]
```

For the same configuration key, local settings override global settings, and global settings override system settings.

## 10. Common Git Configuration Errors

### Error 1: Git Command Not Found

Example:

```text
git: command not found
```

**Possible reason:**

Git is not installed or its executable is not available in the system PATH.

**Solution:**

On Ubuntu:

```bash
sudo apt update
sudo apt install git
```

On Windows, verify that Git for Windows is installed and available in the terminal PATH.

### Error 2: Author Identity Unknown

Example:

```text
Author identity unknown

Please tell me who you are.
```

**Possible reason:**

Git username or email has not been configured.

**Solution:**

```bash
git config --global user.name "Your Name"
git config --global user.email "your-email@example.com"
```

### Error 3: Incorrect Email in Commits

**Possible reason:**

An incorrect email address was configured.

**Solution:**

Update the global email:

```bash
git config --global user.email "correct-email@example.com"
```

If the repository has a local email configuration, update that setting as well:

```bash
git config --local user.email "correct-email@example.com"
```

This changes the configuration used for future commits. It does not automatically modify previous commits.

## 11. Key Takeaways

- Git must be installed before using Git commands.
- Ubuntu supports Git installation through APT.
- Git for Windows provides Git Bash and command-line tools.
- Git username and email identify commit authorship.
- Global configuration applies to the current user across repositories.
- Local configuration applies to a specific repository.
- Local configuration takes priority over global configuration for the same setting.
- Git configuration can be inspected using `git config`.
- The default initial branch name can be configured as `main`.
- Git configuration is separate from GitHub authentication.
