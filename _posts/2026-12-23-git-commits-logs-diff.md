---
layout: post
title: "Commits, Logs, Diff & History"
date: 2026-12-23 12:20:00 +0000
categories: [DevOps, Git & GitHub]
tags: [git, commits, logs, diff]
mermaid: true
---

## Introduction

After staging changes, the next step is to save them as a commit.

A **commit** is a recorded snapshot of the project at a particular point in time. Git uses commits to maintain the project's history.

In this article, we will learn how to create commits, view commit history, inspect previous changes, and compare different versions of a project.

## 1. Understanding Git Commits

A Git commit records the staged changes in the repository.

Each commit contains information such as:

- Commit ID (unique hash)
- Author information
- Commit date
- Commit message
- Reference to the project snapshot
- Parent commit information

A commit helps developers understand what changed and when it changed.

### Git Commit Flow

```mermaid
flowchart TD
    A["Modify Project Files"] --> B["Stage Changes"]
    B --> C["Create Commit"]
    C --> D["Commit Saved in Repository"]
    D --> E["Continue Development"]
    E --> A
```

Each new commit adds another point to the project's history.

## 2. Creating a Commit

The `git commit` command saves staged changes as a new commit.

### Basic Syntax

```bash
git commit -m "Commit message"
```

Example:

```bash
git add README.md
git commit -m "Add project documentation"
```

Example output:

```text
[main a1b2c3d] Add project documentation
 1 file changed, 1 insertion(+)
 create mode 100644 README.md
```

The output shows:

- `main` – Current branch.
- `a1b2c3d` – Short commit hash.
- Commit message – Description of the change.
- File summary – Number of files and changes recorded.

The actual hash and output will differ on your system.

### Commit All Tracked Changes

You can use:

```bash
git commit -am "Update application configuration"
```

This stages and commits modifications and deletions to already-tracked files.

**Important:** This command does not include new untracked files. New files must be added separately using `git add`.

## 3. Writing Meaningful Commit Messages

A commit message should clearly explain what the commit changes.

Good commit messages help developers understand project history without opening every file.

### Examples

| Good Commit Message | Purpose |
|---|---|
| `Add user registration feature` | Adds a new feature |
| `Fix login validation error` | Fixes an issue |
| `Update database configuration` | Updates configuration |
| `Remove unused dashboard component` | Removes unnecessary code |
| `Add API documentation` | Adds documentation |

Avoid unclear messages such as:

```text
update
changes
test
final
```

A useful commit message usually starts with an action word such as:

- Add
- Update
- Fix
- Remove
- Refactor
- Improve

Keep the message short but meaningful.

## 4. Viewing Commit History

Git stores commit history, allowing developers to review previous work.

Use the `git log` command:

```bash
git log
```

Example output:

```text
commit 8f23a91...
Author: Developer <developer@example.com>
Date:   Wed Dec 23 10:30:00 2026 +0530

    Fix login validation

commit a1b2c3d...
Author: Developer <developer@example.com>
Date:   Wed Dec 23 09:45:00 2026 +0530

    Add user registration
```

The latest commit appears first by default.

The output includes:

- Full commit hash
- Author
- Commit date
- Commit message

Press `q` to exit the log viewer.

## 5. Short Commit History

Sometimes we only need a quick overview of previous commits.

Use:

```bash
git log --oneline
```

Example output:

```text
8f23a91 Fix login validation
a1b2c3d Add user registration
c4d5e6f Initial project setup
```

This displays each commit using its short hash and message.

### Limit the Number of Commits

To view only the latest five commits:

```bash
git log -5 --oneline
```

This is useful when a repository has many commits.

## 6. Viewing Commit Details

The `git show` command displays information about a specific commit, including its metadata and changes.

### View the Latest Commit

```bash
git show
```

### View a Specific Commit

```bash
git show a1b2c3d
```

Replace the example hash with an actual commit hash from your repository.

Example output:

```text
commit a1b2c3d...
Author: Developer <developer@example.com>

    Add user registration

diff --git a/register.php b/register.php
new file mode 100644
...
```

This helps us understand exactly what was included in a commit.

## 7. Comparing Changes Using Git Diff

The `git diff` command compares different versions of files.

It helps developers identify additions, deletions, and modifications.

### Compare Working Directory with Staging Area

```bash
git diff
```

Displays changes that have not been staged.

### Compare Staging Area with Latest Commit

```bash
git diff --staged
```

Displays changes that are staged but not yet committed.

### Compare Two Commits

```bash
git diff commit1 commit2
```

Example:

```bash
git diff a1b2c3d 8f23a91
```

This displays the differences between the two selected commits.

### Understanding Diff Output

Example:

```diff
- Welcome to the old application
+ Welcome to the new application
```

Meaning:

- `-` represents a removed line.
- `+` represents an added line.

Git uses this format to show changes between file versions.

## 8. Understanding Commit Hashes

Every Git commit receives a unique identifier called a **commit hash**.

Git generates this identifier using a cryptographic hash function.

Example:

```text
8f23a91c4d5e6f...
```

A commit hash helps Git identify a particular commit.

### Full and Short Hashes

- Full hash – Complete commit identifier.
- Short hash – Shortened representation used for convenience.

For example:

```text
Full:  8f23a91c4d5e6f...
Short: 8f23a91
```

Git normally accepts an unambiguous short hash when referring to a commit.

### Get the Latest Commit Hash

```bash
git rev-parse HEAD
```

This displays the full hash of the latest commit.

To display the short hash:

```bash
git rev-parse --short HEAD
```

## 9. Viewing Changes Between Two Commits

Sometimes developers need to understand how a project changed between two points in its history.

Git allows us to compare commits and inspect individual file changes.

### View Files Changed Between Commits

```bash
git diff --name-only commit1 commit2
```

Example:

```bash
git diff --name-only a1b2c3d 8f23a91
```

This displays only the names of files that changed.

### View Change Summary

```bash
git diff --stat commit1 commit2
```

Example output:

```text
 login.php      | 5 +++--
 register.php   | 12 ++++++++++++
 2 files changed, 14 insertions(+), 3 deletions(-)
```

This provides a summary without displaying every changed line.

### View a File from a Previous Commit

```bash
git show commit1:README.md
```

This displays the contents of `README.md` as it existed in the selected commit.

It does not modify your current working file.

## 10. Practical Commit Workflow

Let's create a small project and record multiple changes.

### Step 1: Create a Repository

```bash
mkdir commit-practice
cd commit-practice
git init
```

### Step 2: Create a README File

```bash
echo "# Commit Practice" > README.md
git add README.md
git commit -m "Add project README"
```

### Step 3: Update the README

```bash
echo "Learning Git commit history" >> README.md
```

### Step 4: Stage and Commit the Update

```bash
git add README.md
git commit -m "Update project README"
```

### Step 5: View Commit History

```bash
git log --oneline
```

Example output:

```text
b2c3d4e Update project README
a1b2c3d Add project README
```

### Step 6: Inspect the Latest Commit

```bash
git show
```

### Step 7: Compare Both Commits

```bash
git diff a1b2c3d b2c3d4e
```

The output shows the additional line introduced in the second commit.

This workflow demonstrates how Git records project changes and allows us to inspect previous versions.

## 11. Key Takeaways

- A commit records staged changes in the repository.
- `git commit` creates a new commit.
- Meaningful commit messages make project history easier to understand.
- `git log` displays commit history.
- `git log --oneline` provides a compact history.
- `git show` displays the details of a commit.
- `git diff` compares different versions of files.
- Commit hashes identify individual commits.
- `git diff --stat` provides a summary of changes.

Understanding commits and history helps developers track project progress, review previous changes, and collaborate more effectively.
