---
layout: post
title: "Git Rebase and Cherry-pick"
date: 2026-12-24 10:10:00 +0000
categories: [DevOps, Git & GitHub]
tags: [git, rebase, cherry-pick]
mermaid: true
---

## Introduction

Git provides different ways to manage changes across branches.

In previous topics, we learned how to create branches and combine them using merging.

Git also provides two useful commands:

- **Rebase:** Moves a branch's commits onto another starting point to create a different project history.
- **Cherry-pick:** Applies the changes introduced by a specific commit to the current branch.

In this article, we will understand both commands, their differences, and how to use them in practical development workflows.

## 1. What is Git Rebase?

Git Rebase is a command used to move or replay commits from one branch onto another starting point.

It helps maintain a more linear project history.

For example, imagine that a developer is working on a feature branch while the main branch receives new updates.

The developer can use rebase to place the feature branch's commits on top of the latest main branch commit.

### Example

```mermaid
flowchart TD
    subgraph BEFORE["Before Rebase"]
        direction LR
        A["Initial Commit"] --> B["Project Setup"]
        B --> C["Main Update"]
        B --> D["Feature Change 1"]
        D --> E["Feature Change 2"]
    end
```

After rebasing the feature branch onto main:

```mermaid
flowchart TD
    A["Initial Commit"] --> B["Project Setup"]
    B --> C["Main Update"]
    C --> D["Feature Change 1"]
    D --> E["Feature Change 2"]
```

The feature commits are replayed on top of the updated main branch.

**Important:** Rebase creates new commit IDs for the replayed commits because their parent history changes.

## 2. Why Do We Need Rebase?

Rebase is useful in several development situations.

- **Updated Branch:** Include the latest changes from the main branch in a feature branch.
- **Linear History:** Keep project history easier to follow.
- **Cleaner Integration:** Organize feature development before merging.
- **Code Collaboration:** Update a feature branch with recent changes from another branch.

Rebase changes commit history, so it should be used carefully, especially when working with shared branches.

## 3. Basic Rebase Command

The `git rebase` command moves the current branch's commits onto another branch's latest commit.

### Basic Syntax

```bash
git rebase branch-name
```

### Example

First, switch to the feature branch:

```bash
git switch feature/login
```

Then rebase it onto main:

```bash
git rebase main
```

Git replays the feature branch commits on top of the latest commit in `main`.

**Remember:** Run this command while you are on the branch that you want to rebase.

## 4. Rebase vs Merge

Both rebase and merge help integrate changes from different branches, but they handle project history differently.

### Merge

Merge combines branch histories. When a normal three-way merge is required, Git creates a merge commit.

```mermaid
flowchart TD
    A["Initial Commit"] --> B["Project Setup"]
    B --> C["Main Update"]
    B --> D["Feature Change"]
    C --> E["Merge Commit"]
    D --> E
```

### Rebase

Rebase replays the feature branch commits on top of the target branch.

```mermaid
flowchart TD
    A["Initial Commit"] --> B["Project Setup"]
    B --> C["Main Update"]
    C --> D["Feature Change 1"]
    D --> E["Feature Change 2"]
```

### Key Differences

| Feature | Merge | Rebase |
|---|---|---|
| Purpose | Combine branch histories | Replay commits onto a new base |
| History | Preserves branch structure | Creates a more linear history |
| Merge commit | May create one | Does not create a merge commit for the rebase itself |
| Existing commit IDs | Existing commits are preserved | Replayed commits get new IDs |
| Shared branches | Generally suitable | Requires extra care |

Neither approach is always better. The choice depends on the team's workflow and project requirements.

## 5. Handling Rebase Conflicts

Sometimes Git cannot automatically replay a commit because its changes conflict with the target branch.

In that situation, Git pauses the rebase and asks us to resolve the conflict.

### Example

```bash
git switch feature/login
git rebase main
```

Example output:

```text
CONFLICT (content): Merge conflict in app.txt
error: could not apply a1b2c3d... Update login configuration
```

Git has paused the rebase.

### Step 1: Check the Conflict

```bash
git status
```

This displays the files that need conflict resolution.

### Step 2: Open and Edit the File

Git inserts conflict markers into the affected file.

Example:

```text
<<<<<<< HEAD
Application Status: Production
=======
Application Status: Testing
>>>>>>> a1b2c3d
```

Review both versions and edit the file to contain the correct final content.

Remove all conflict markers.

### Step 3: Stage the Resolved File

```bash
git add app.txt
```

This tells Git that the conflict has been resolved.

## 6. Continuing a Rebase

After resolving the conflict and staging the file, continue the rebase.

```bash
git rebase --continue
```

Git continues replaying the remaining commits.

If another conflict occurs, resolve it and repeat the process.

After the rebase finishes, verify the history:

```bash
git log --oneline --graph
```

## 7. Aborting a Rebase

If you want to cancel an ongoing rebase, use:

```bash
git rebase --abort
```

This attempts to return the branch and working tree to their state before the rebase started.

Use this command when the rebase cannot be completed or you decide not to continue.

**Important:** Protect uncommitted work before starting a rebase. Do not assume aborting will recover every kind of pre-existing local change.

## 8. What is Git Cherry-pick?

Git Cherry-pick is a command that applies the changes introduced by a specific commit to the current branch.

Unlike merge and rebase, which work with branch histories, cherry-pick allows us to select individual commits.

### Example

Imagine two branches:

- `main` contains the main application.
- `feature/payment` contains payment-related development.

A developer wants to apply only one specific bug fix from the feature branch to main.

Instead of merging the entire feature branch, the developer can cherry-pick that commit.

```mermaid
flowchart TD
    A["Main Branch"] --> B["Project Setup"]
    B --> C["Main Development"]

    B --> D["Feature Commit 1"]
    D --> E["Bug Fix Commit"]
    E --> F["Feature Commit 3"]

    E -. "Cherry-pick this commit" .-> C
    C --> G["New Commit in Main"]
```

The selected commit's changes are applied to the current branch as a new commit.

## 9. Applying a Specific Commit

The `git cherry-pick` command applies changes from a selected commit.

### Basic Syntax

```bash
git cherry-pick commit-hash
```

### Step 1: Find the Commit Hash

```bash
git log --oneline feature/payment
```

Example output:

```text
c3d4e5f Add payment validation
b2c3d4e Fix payment calculation
a1b2c3d Add payment page
```

Suppose we only need the payment calculation fix.

### Step 2: Switch to the Target Branch

```bash
git switch main
```

### Step 3: Cherry-pick the Required Commit

```bash
git cherry-pick b2c3d
```

Git applies the selected commit's changes to the current branch and normally creates a new commit.

**Important:** The new commit has a different hash from the original commit because it has a different parent history.

## 10. Handling Cherry-pick Conflicts

Cherry-pick can also produce conflicts when Git cannot apply the selected commit automatically.

### Step 1: Check the Conflict

```bash
git status
```

Identify the files that need attention.

### Step 2: Resolve the Conflict

Open the affected file, review the changes, and remove the conflict markers.

### Step 3: Stage the Resolved File

```bash
git add app.txt
```

### Step 4: Continue Cherry-pick

```bash
git cherry-pick --continue
```

Git completes the cherry-pick after the conflict is resolved.

### Abort Cherry-pick

If you decide not to continue:

```bash
git cherry-pick --abort
```

This attempts to return the current operation to its state before the cherry-pick started.

## 11. Practical Rebase Workflow

Let's understand rebase using a simple project.

### Step 1: Create a Repository

```bash
mkdir rebase-practice
cd rebase-practice
git init
```

### Step 2: Create the Initial Commit

```bash
echo "Application Setup" > app.txt
git add app.txt
git commit -m "Initial application setup"
```

### Step 3: Create a Feature Branch

```bash
git switch -c feature/login
```

Add a feature change:

```bash
echo "Login Feature" >> app.txt
git add app.txt
git commit -m "Add login feature"
```

### Step 4: Update Main Branch

```bash
git switch main
```

Add another change:

```bash
echo "Main Configuration" >> app.txt
git add app.txt
git commit -m "Update main configuration"
```

### Step 5: Rebase Feature Branch

```bash
git switch feature/login
git rebase main
```

Git replays the feature commit on top of the latest main commit.

### Step 6: Verify the History

```bash
git log --oneline --graph --all
```

The feature commit should now appear after the latest main commit.

## 12. Practical Cherry-pick Workflow

Let's create another small project to understand cherry-pick.

### Step 1: Create a Repository

```bash
mkdir cherry-pick-practice
cd cherry-pick-practice
git init
```

### Step 2: Create an Initial Commit

```bash
echo "Application Setup" > app.txt
git add app.txt
git commit -m "Initial application setup"
```

### Step 3: Create a Feature Branch

```bash
git switch -c feature/payment
```

Create two changes:

```bash
echo "Payment Page" > payment.txt
git add payment.txt
git commit -m "Add payment page"
```

```bash
echo "Payment Validation" > validation.txt
git add validation.txt
git commit -m "Add payment validation"
```

### Step 4: Find the Required Commit

```bash
git log --oneline
```

Example output:

```text
c3d4e5f Add payment validation
b2c3d4e Add payment page
a1b2c3d Initial application setup
```

### Step 5: Switch to Main

```bash
git switch main
```

### Step 6: Cherry-pick the Validation Commit

```bash
git cherry-pick c3d4e5f
```

Now the changes introduced by the payment validation commit are applied to `main`.

Only the selected commit's changes are applied, not the entire feature branch history.

**Note:** In this example, the selected commit adds `validation.txt` independently. In real projects, a commit may depend on earlier changes, so cherry-picking it alone may not produce a working application.

## 13. Common Mistakes

| Mistake | Correct Approach |
|---|---|
| Rebasing the wrong branch | Switch to the feature branch before rebasing |
| Rebasing a shared branch without coordination | Coordinate with the team before rewriting shared history |
| Forgetting to resolve rebase conflicts | Resolve conflicts and use `git rebase --continue` |
| Using cherry-pick without checking the commit | Inspect the commit using `git show` |
| Cherry-picking dependent changes without their requirements | Check whether the selected commit needs earlier changes |
| Confusing merge and rebase | Understand how each command changes project history |

### Important Safety Note

Rebase can rewrite commit history.

Avoid rebasing commits that other developers have already based their work on unless the team has agreed on how to handle the rewritten history.

If a rewritten branch has already been pushed, updating the remote may require a force push. Never use `git push --force` carelessly on a shared branch.

## 14. Key Takeaways

- Git Rebase replays commits onto a new starting point.
- Rebase helps maintain a linear project history.
- Merge combines branch histories and may create a merge commit.
- Rebase changes the commit IDs of replayed commits.
- `git rebase` starts a rebase operation.
- `git rebase --continue` continues after conflict resolution.
- `git rebase --abort` attempts to cancel an ongoing rebase.
- Git Cherry-pick applies changes from a specific commit.
- `git cherry-pick --continue` continues after resolving a conflict.
- `git cherry-pick --abort` cancels an ongoing cherry-pick.

Understanding rebase and cherry-pick gives developers more control over project history and helps them manage changes across branches effectively.
