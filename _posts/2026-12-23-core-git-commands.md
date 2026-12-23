---
layout: post
title: "Core Git Commands & Staging"
date: 2026-12-23 12:15:00 +0000
categories: [DevOps, Git & GitHub]
tags: [git, commands, staging]
mermaid: true
---

## Introduction

Git provides commands to manage project files and track changes. In this article, we will learn the essential commands used in everyday Git workflows.

We will create a repository, add files, manage staged changes, ignore unnecessary files, and review changes before committing them.

## 1. Initialize a Git Repository

Before tracking a project with Git, we need to initialize a repository.

The `git init` command creates a new Git repository in the current directory.

```bash
mkdir git-practice
cd git-practice
git init
```

Example output:

```text
Initialized empty Git repository in /home/user/git-practice/.git/
```

Git creates a hidden `.git` directory to store repository information.

To check whether the repository was initialized:

```bash
git status
```

## 2. Check Repository Status

The `git status` command shows the current state of files in a repository.

It helps us identify:

- New files that Git is not tracking.
- Modified files that have not been staged.
- Files that are already staged for commit.

Example:

```bash
git status
```

Output:

```text
On branch main

No commits yet

Untracked files:
  README.md

nothing added to commit but untracked files present
```

### Short Status Output

For a compact view, use:

```bash
git status --short
```

Example:

```text
?? README.md
 M app.php
M  config.php
```

Meaning:

| Symbol | Meaning |
|---|---|
| `??` | Untracked file |
| ` M` | Modified but not staged |
| `M ` | Modified and staged |
| `A ` | New file staged |
| `D ` | Deleted file staged |
| `MM` | Staged changes and additional unstaged changes |

The first column represents the staging area, and the second column represents the working tree.

## 3. Add Files to Staging

The `git add` command moves changes into the staging area so they can be included in the next commit.

### Add a Single File

```bash
git add README.md
```

### Add Multiple Files

```bash
git add README.md app.php
```

### Add All Changes in the Current Directory

```bash
git add .
```

This stages changes under the current directory, including its subdirectories.

### Add All Changes in the Repository

```bash
git add -A
```

This stages new files, modifications, and deletions across the working tree.

**Important:** `git add .` and `git add -A` can have different scopes depending on the directory from which you run them.

## 4. Remove Files from Staging

Sometimes we may accidentally stage a file or decide not to include it in the next commit.

Use `git restore --staged` to remove it from staging.

```bash
git restore --staged README.md
```

This command removes the file's changes from the staging area but keeps the actual file and its content in the working directory.

To verify:

```bash
git status
```

**Remember:** Unstaging a file does not delete it or undo its changes.

## 5. Ignore Files Using .gitignore

Not every project file needs to be tracked by Git.

Some files contain temporary data, local settings, dependencies, or sensitive information. We can tell Git to ignore these files using a `.gitignore` file.

Create the file:

```bash
touch .gitignore
```

Add these patterns:

```gitignore
.env
*.log
node_modules/
vendor/
.idea/
```

### What Do These Patterns Mean?

| Pattern | Purpose |
|---|---|
| `.env` | Ignore the environment configuration file |
| `*.log` | Ignore files ending with `.log` |
| `node_modules/` | Ignore the Node.js dependency directory |
| `vendor/` | Ignore the Composer dependency directory |
| `.idea/` | Ignore IDE configuration files |

Now Git will ignore matching untracked files.

### Important: Already Tracked Files

`.gitignore` does not automatically stop tracking files that Git already tracks.

For example, if `.env` was previously committed, adding it to `.gitignore` will not remove it from Git tracking.

To stop tracking it while keeping the local file:

```bash
git rm --cached .env
```

Then stage the `.gitignore` file:

```bash
git add .gitignore
```

If a secret has already been committed, adding it to `.gitignore` is not enough. The exposed credential should be revoked or changed.

## 6. Remove and Rename Tracked Files

Git provides commands to remove or rename files while keeping track of the changes.

### Remove a File

```bash
git rm old-file.txt
```

This removes the file from the working directory and stages its deletion.

### Rename a File

```bash
git mv old-name.txt new-name.txt
```

This renames the file and stages the change.

Git detects renames when comparing repository snapshots. It does not store a separate rename object.

## 7. View Staged and Unstaged Changes

Before committing, it is useful to review exactly what has changed.

Git provides different commands for checking changes.

### View Unstaged Changes

```bash
git diff
```

Shows differences between the working directory and the staging area.

### View Staged Changes

```bash
git diff --staged
```

Shows differences between the staging area and the latest commit.

You can also use:

```bash
git diff --cached
```

Both `--staged` and `--cached` perform the same comparison.

### Check Changes in a Specific File

```bash
git diff -- README.md
```

This displays unstaged changes in the selected file.

To inspect staged changes in that file:

```bash
git diff --staged -- README.md
```

## 8. Practical Git Workflow

Let's combine the commands in a simple project.

### Step 1: Create a Project

```bash
mkdir my-project
cd my-project
git init
```

### Step 2: Create Project Files

```bash
echo "# My Project" > README.md
echo "This is my first Git project." > notes.txt
```

### Step 3: Create a .gitignore File

```bash
echo "*.log" > .gitignore
echo ".env" >> .gitignore
```

### Step 4: Check Repository Status

```bash
git status
```

Git will show the newly created files as untracked.

### Step 5: Stage the Required Files

```bash
git add README.md notes.txt .gitignore
```

### Step 6: Review Staged Changes

```bash
git diff --staged
```

This displays the changes that are prepared for the next commit.

### Step 7: Verify the Staging Area

```bash
git status
```

The selected files should now appear under the changes to be committed section.

The changes are staged and ready for a commit.

## 9. Common Git Command Mistakes

| Mistake | Correct Approach |
|---|---|
| Running Git commands outside the intended repository | Check the current directory before running commands |
| Forgetting to stage modified files | Use `git add` |
| Accidentally staging a file | Use `git restore --staged` |
| Expecting `.gitignore` to untrack existing files | Use `git rm --cached` |
| Committing without reviewing changes | Check `git diff` and `git diff --staged` |
| Using `git add .` from an unexpected directory | Understand its current-directory scope |

## 10. Key Takeaways

- `git init` creates a new Git repository.
- `git status` shows the current state of files.
- `git add` stages changes for the next commit.
- `git restore --staged` removes changes from staging without deleting local content.
- `.gitignore` prevents matching untracked files from being added.
- `git rm` removes tracked files and stages their deletion.
- `git mv` renames files and stages the change.
- `git diff` and `git diff --staged` help review changes before committing.

Understanding these commands helps us manage project changes safely and prepare them for commits.
