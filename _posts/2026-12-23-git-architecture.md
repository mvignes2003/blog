---
layout: post
title: "Git Architecture: Working Tree, Index & Repository"
date: 2026-12-23 12:10:00 +0000
categories: [DevOps, Git & GitHub]
tags: [git, architecture]
mermaid: true
---

## 1. Understanding Git Architecture

Git uses a structured workflow to manage changes made to project files.

When a developer modifies a file, Git does not immediately save that change as part of the project history.

Instead, Git provides three important areas:

1. Working Tree
2. Staging Area (Index)
3. Git Repository

Each area has a different responsibility.

Understanding these areas helps developers control which changes are included in a commit.

### Git Architecture Overview

```mermaid
flowchart LR
    A[Working Tree] -->|git add| B[Staging Area]
    B -->|git commit| C[Git Repository]
    C -->|Checkout or Restore| A
```

The basic process is:

- Modify files in the Working Tree.
- Select changes for the next commit using the Staging Area.
- Save the staged changes in the Git Repository through a commit.

## 2. What is a Working Tree?

The **Working Tree** is the directory where developers work on project files.

It contains the current checked-out version of the project files.

Developers can create, modify, and delete files in this directory.

### Example

Consider a project with the following structure:

```text
my-project/
├── index.html
├── style.css
├── script.js
└── README.md
```

When a developer opens and edits `index.html`, the modification happens in the Working Tree.

Git can detect that the file has changed compared with the version currently recorded in the index.

### Check Working Tree Status

```bash
git status
```

Example output:

```text
On branch main

Changes not staged for commit:
  modified:   index.html
```

This indicates that `index.html` has been modified but its changes have not yet been staged.

### Important Points

- Developers make changes in the Working Tree.
- New files are initially untracked.
- Modified files may differ from the staged or committed version.
- Changes in this area are not automatically committed.

## 3. What is the Staging Area (Index)?

The **Staging Area**, also called the **Index**, is an intermediate area where developers prepare changes before committing them.

It allows developers to choose exactly which file changes should be included in the next commit.

Instead of committing every modified file, developers can stage only the changes they want.

### Example

Suppose a project contains three modified files:

```text
index.html
style.css
script.js
```

A developer wants to include only `index.html` and `style.css` in the next commit.

They can stage those files:

```bash
git add index.html style.css
```

Now those two files are staged, while `script.js` remains unstaged.

Check the status:

```bash
git status
```

Example output:

```text
On branch main

Changes to be committed:
  modified:   index.html
  modified:   style.css

Changes not staged for commit:
  modified:   script.js
```

This demonstrates how the Staging Area gives developers control over what enters a commit.

### Why Do We Need the Staging Area?

- Select specific files for a commit.
- Prepare related changes together.
- Avoid including unrelated modifications.
- Review staged changes before committing.

## 4. What is the Git Repository?

The **Git Repository** is where Git stores project history and the data needed to manage versions.

When developers commit staged changes, Git records a new commit in the repository.

A commit contains information such as:

- Commit identifier.
- Author information.
- Committer information.
- Commit message.
- Timestamp.
- References to the project's recorded content and its parent commit or commits.

Each commit represents a recorded state of the project.

### Example

After staging the required files, create a commit:

```bash
git commit -m "Update homepage styling"
```

Git records the staged changes as a new commit.

To view the commit history:

```bash
git log --oneline
```

Example output:

```text
a1b2c3d Update homepage styling
e4f5g6h Initial project setup
```

The displayed identifiers are illustrative.

### Important Points

- The repository maintains project history.
- Commits record staged changes.
- Previous commits remain available for reference.
- Git can compare different versions of a project.

## 5. Understanding the .git Directory

When a repository is initialized using Git, Git creates a hidden directory named `.git`.

This directory contains the internal information required to manage the repository.

### Example Project Structure

```text
my-project/
├── .git/
│   ├── HEAD
│   ├── config
│   ├── objects/
│   ├── refs/
│   └── index
├── index.html
├── style.css
└── README.md
```

### Important Components

| Component | Purpose |
|---|---|
| `HEAD` | Identifies the currently checked-out branch or commit |
| `config` | Stores repository-specific configuration |
| `objects/` | Stores Git objects such as commits, trees, and blobs |
| `refs/` | Stores references such as branch and tag names |
| `index` | Stores the current staging information |

### Understanding Git Objects

Git internally stores project information using different object types.

**1. Blob**

A Blob stores file content.

It does not store the filename or directory structure itself.

**2. Tree**

A Tree represents a directory structure and references files and subdirectories.

**3. Commit**

A Commit records a project snapshot by referencing a tree and storing metadata such as author, committer, message, and parent commit information.

**4. Tag**

An annotated Tag object stores information about a tagged object, including tagger details and a message.

Lightweight tags are different: they are references directly pointing to an existing object.

### Git Object Relationship

```mermaid
flowchart TD
    A[Commit Object] --> B[Tree Object]
    A --> C[Parent Commit]
    B --> D[Blob: index.html]
    B --> E[Blob: style.css]
    B --> F[Tree: assets]
    F --> G[Blob: logo.png]
```

This is a simplified representation of how Git connects commits, directories, and file contents.

**Important:** Avoid manually modifying files inside `.git`. Doing so can damage repository information.

## 6. How Changes Move Through Git

Let's understand how a file moves through the three main Git areas.

Suppose a developer creates a file named `app.py`.

### Step 1: Create a File

```bash
echo "print('Hello Git')" > app.py
```

The file is created in the Working Tree.

At this point, Git sees it as an untracked file.

### Step 2: Check File Status

```bash
git status
```

Example output:

```text
Untracked files:
  app.py
```

### Step 3: Stage the File

```bash
git add app.py
```

The file is now included in the Staging Area.

### Step 4: Check Staged Changes

```bash
git status
```

Example output:

```text
Changes to be committed:
  new file:   app.py
```

### Step 5: Commit the File

```bash
git commit -m "Add Python application"
```

The staged changes are now recorded in the Git Repository.

### Complete Workflow

```mermaid
flowchart TD
    A[Create app.py] --> B[Working Tree: Untracked]
    B -->|git add app.py| C[Staging Area: Staged]
    C -->|git commit| D[Repository: Committed]
```

## 7. Git File States

Git uses different file states to describe the relationship between files in the Working Tree, Index, and Repository.

### 7.1 Untracked

A new file exists in the Working Tree but is not tracked by Git.

Example:

```text
?? app.py
```

### 7.2 Modified

A tracked file has been changed in the Working Tree.

Its current content differs from the corresponding staged or committed version.

Example:

```text
 M app.py
```

### 7.3 Staged

Changes have been added to the Index and are prepared for the next commit.

Example:

```text
M  app.py
```

### 7.4 Committed

The staged changes have been recorded in the repository through a commit.

After a successful commit, the corresponding changes are no longer pending.

### File State Comparison

| State | Meaning |
|---|---|
| Untracked | New file not yet tracked by Git |
| Modified | Tracked file has unstaged changes |
| Staged | Changes are prepared for the next commit |
| Committed | Changes are recorded in repository history |

**Note:** A file can have both staged and unstaged modifications at the same time. For example, a developer can stage a file and then modify it again before committing.

## 8. Understanding Staged and Unstaged Changes

One important Git concept is that staging captures the version of a file at the time it is added to the Index.

Consider this example:

1. Modify `app.py`.
2. Stage the file.
3. Modify `app.py` again.
4. Check Git status.

```bash
git add app.py
```

After staging, make another modification:

```bash
echo "print('Second change')" >> app.py
```

Now check:

```bash
git status
```

Git may display:

```text
Changes to be committed:
  modified:   app.py

Changes not staged for commit:
  modified:   app.py
```

This means:

- The first modification is staged.
- The second modification remains unstaged.
- The next commit will include the staged version, not the later unstaged modification.

This is why reviewing the Staging Area before committing is important.

## 9. Common Git Architecture Mistakes

| Mistake | Explanation |
|---|---|
| Thinking `git add` creates a commit | It only stages changes |
| Thinking all modified files are automatically staged | Only selected changes enter the Index |
| Confusing the Working Tree with the Repository | One is where files are edited; the other stores Git history |
| Deleting the `.git` directory | Removes the repository's Git metadata and local history |
| Assuming staging saves changes permanently | Staged changes are not yet committed |
| Editing a file after staging and assuming the new edit is staged | Later modifications remain unstaged until added again |

## 10. Key Takeaways

- Git uses the Working Tree, Staging Area, and Repository to manage changes.
- The Working Tree is where developers edit project files.
- The Staging Area prepares selected changes for a commit.
- The Git Repository stores committed project history.
- The `.git` directory contains repository metadata and internal objects.
- Git stores data using Blob, Tree, Commit, and Tag objects.
- Files can be untracked, modified, staged, or committed.
- `git add` stages changes, while `git commit` records them in repository history.
- Understanding Git architecture makes it easier to work with Git commands and manage project changes.
