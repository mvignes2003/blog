---
layout: post
title: "Branching and Merging Strategies"
date: 2026-12-24 10:00:00 +0000
categories: [DevOps, Git & GitHub]
tags: [git, branching, merging]
mermaid: true
---

## Introduction

When developers work on a project, they often need to develop new features, fix bugs, or experiment with changes without affecting the existing application.

Git provides a feature called **Branching** to make this possible.

A branch allows developers to work on a separate line of development. After completing the work, they can combine the changes with another branch using **Merging**.

In this article, we will learn how Git branches work, how to create and switch branches, and how to merge changes.

## 1. What is a Git Branch?

A Git branch is a separate line of development within a repository.

It allows developers to work on different features or fixes independently without directly changing the main development line.

For example, imagine an application that already has a login feature. A developer wants to add a registration feature.

Instead of making changes directly to the main branch, the developer can create a new branch and work there.

```mermaid
flowchart TD
    A["Main Branch"] --> B["Create Feature Branch"]
    B --> C["Develop New Feature"]
    C --> D["Test Changes"]
    D --> E["Merge into Main"]
```

A Git branch is lightweight. It is simply a movable reference to a commit, not a complete copy of the entire project.

## 2. Why Do We Need Branches?

Branches help developers manage project development more safely and efficiently.

Common reasons for using branches include:

- **Feature Development:** Develop new features separately.
- **Bug Fixing:** Fix application issues without interrupting other work.
- **Experimentation:** Test new ideas without changing the main branch.
- **Team Collaboration:** Allow multiple developers to work independently.
- **Code Review:** Review changes before adding them to the main branch.

### Example

Imagine a team developing an e-commerce application.

Different developers can work on separate branches:

| Branch | Purpose |
|---|---|
| `main` | Stable application code |
| `feature/login` | Login functionality |
| `feature/payment` | Payment functionality |
| `fix/cart-error` | Fix shopping cart issue |

After development and testing, these changes can be merged into the main development branch.

## 3. Understanding the Main Branch

The main branch is commonly used as the primary development or integration branch in a repository.

In modern Git projects, the default branch is commonly named `main`.

Some older repositories may use `master` or another name.

A repository can contain multiple branches, but they do not automatically share uncommitted changes.

### Example Branch Structure

```mermaid
flowchart TB
    subgraph MAIN["Main Branch"]
        direction LR
        A["Initial Commit"] --> B["Project Setup"]
        B --> C["Update Documentation"]
        C --> D["Merge Feature"]
        D --> E["Continue Development"]
    end

    subgraph FEATURE["Feature Login Branch"]
        direction LR
        F["Login Page"] --> G["Login Validation"]
    end

    B --> F
    G --> D
```

Here:

- `main` contains the primary project history.
- `feature/login` contains login-related development.
- The feature branch is merged back into `main`.

## 4. Creating a New Branch

The `git branch` command is used to create and manage branches.

### Create a Branch

```bash
git branch feature/login
```

This creates a new branch named `feature/login`.

**Important:** Creating a branch does not automatically switch to it.

### List All Local Branches

```bash
git branch
```

Example output:

```text
  feature/login
* main
```

The `*` symbol identifies the currently selected branch.

### View All Branches

```bash
git branch -a
```

This displays local branches and remote-tracking branches.

## 5. Switching Between Branches

To move from one branch to another, use the `git switch` command.

### Switch to an Existing Branch

```bash
git switch feature/login
```

Example output:

```text
Switched to branch 'feature/login'
```

Now, new commits will be created on the selected branch.

### Switch Back to Main

```bash
git switch main
```

Git changes the working directory to match the selected branch, subject to any existing local changes and whether they can be carried safely.

## 6. Create and Switch to a Branch

Instead of creating a branch and switching separately, we can perform both operations using one command.

```bash
git switch -c feature/payment
```

This command:

1. Creates a new branch named `feature/payment`.
2. Switches to that branch immediately.

This is a commonly used command when starting new feature development.

## 7. Deleting Branches

After merging a feature branch, we may no longer need it.

Git provides commands to delete branches.

### Delete a Merged Branch

```bash
git branch -d feature/login
```

Git deletes the local branch if it has been fully merged into its upstream branch or current branch.

### Force Delete a Branch

```bash
git branch -D feature/login
```

This deletes the local branch even if Git considers it unmerged.

**Warning:** Force deletion can remove the branch reference to commits that are not reachable elsewhere. Make sure you do not need those commits before using it.

Deleting a local branch does not automatically delete its remote counterpart.

## 8. Understanding Git Merge

Merging combines changes from one branch into another branch.

For example, after completing login development in `feature/login`, we may want to include those changes in `main`.

First, switch to the branch that should receive the changes.

```bash
git switch main
```

Then merge the feature branch:

```bash
git merge feature/login
```

The merge command combines the selected branch's changes into the current branch.

### Basic Merge Flow

```mermaid
flowchart TD
    A["Create feature/login"] --> B["Develop Login Feature"]
    B --> C["Test Feature"]
    C --> D["Switch to main"]
    D --> E["Merge feature/login"]
    E --> F["Login Feature Included in main"]
```

**Important:** The merge command does not automatically delete the source branch.

## 9. Fast-Forward Merge

A fast-forward merge happens when the target branch has not moved forward since the feature branch was created.

In this situation, Git can simply move the target branch reference forward.

### Example

```mermaid
flowchart LR
    A["Initial Commit"] --> B["Project Setup"]
    B --> C["Login Page"]
    C --> D["Login Validation"]

    B -.-> M["main before merge"]
    D -.-> F["feature/login"]
```

Here, `main` has no new commits after the feature branch was created.

Git can move `main` forward to the latest commit on `feature/login` without creating an additional merge commit.

### Perform a Fast-Forward Merge

```bash
git switch main
git merge feature/login
```

Example output:

```text
Updating a1b2c3d..d4e5f6a
Fast-forward
 login.php | 20 ++++++++++++++++++++
 1 file changed, 20 insertions(+)
```

The actual commit hashes and output will differ.

## 10. Three-Way Merge

A three-way merge happens when both branches have new commits after they separated from their common ancestor.

Git uses three versions to combine changes:

1. Common ancestor commit.
2. Latest commit from the current branch.
3. Latest commit from the branch being merged.

### Example

```mermaid
flowchart TD
    A["Initial Commit"] --> B["Project Setup"]

    B --> C["Update Homepage"]
    B --> D["Login Feature"]

    C --> E["Merge Commit"]
    D --> E

    E --> F["Continue Development"]
```

Here, both branches have different commits.

Git creates a merge commit to record the combination of both development histories when the merge succeeds as a normal three-way merge.

### Perform a Three-Way Merge

```bash
git switch main
git merge feature/login
```

Example output:

```text
Merge made by the 'ort' strategy.
 login.php | 20 ++++++++++++++++++++
 1 file changed, 20 insertions(+)
```

The `ort` strategy is Git's default strategy for many ordinary two-branch merges.

## 11. Practical Branching and Merging Workflow

Let's create a small project and understand how branching works.

### Step 1: Create a Repository

```bash
mkdir branching-practice
cd branching-practice
git init
```

### Step 2: Create the Initial Project File

```bash
echo "# My Application" > README.md
git add README.md
git commit -m "Initial project setup"
```

### Step 3: Create a Feature Branch

```bash
git switch -c feature/login
```

Now we are working on the `feature/login` branch.

### Step 4: Add a New Feature

```bash
echo "Login functionality" > login.txt
git add login.txt
git commit -m "Add login functionality"
```

### Step 5: Switch Back to Main

```bash
git switch main
```

The `login.txt` file will not appear in the main branch because the feature has not been merged yet.

### Step 6: Merge the Feature Branch

```bash
git merge feature/login
```

Git now includes the feature branch changes in `main`.

### Step 7: Verify the Branches

```bash
git branch
```

Example output:

```text
  feature/login
* main
```

To verify the commit history:

```bash
git log --oneline --graph --all
```

This displays the commit history of all local branches in a graphical text format.

## 12. Common Branching Mistakes

| Mistake | Correct Approach |
|---|---|
| Creating a branch but forgetting to switch | Use `git switch` |
| Developing directly on the wrong branch | Check the current branch with `git branch` |
| Merging while on the wrong branch | Switch to the intended target branch first |
| Deleting an unfinished branch | Verify its commits before deletion |
| Assuming merge deletes the source branch | Delete it separately when appropriate |
| Merging without reviewing changes | Review and test changes before merging |

## 13. Key Takeaways

- A branch provides a separate line of development.
- `git branch` creates and lists branches.
- `git switch` changes the current branch.
- `git switch -c` creates and switches to a new branch.
- `git branch -d` deletes a merged local branch.
- `git merge` combines changes from another branch.
- Fast-forward merge moves a branch reference forward.
- Three-way merge combines histories using a common ancestor.
- Branching makes feature development and team collaboration easier.

Understanding branching and merging is essential when working with Git in real-world software development teams.
