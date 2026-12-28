---
layout: post
title: "Forks, Upstream & Pull Requests"
date: 2026-12-28 10:05:00 +0000
categories: [DevOps, Git & GitHub]
tags: [github, forks, pull-requests]
mermaid: true
---

## 1. What Is Forking in GitHub?

A **fork** is a copy of another user's repository under your own GitHub account.

Forking allows you to work on a project without directly modifying the original repository.

For example:

- Developer A owns a repository on GitHub.
- Developer B wants to contribute to that project.
- Developer B creates a fork of the original repository.
- Developer B makes changes in their own fork.
- Developer B submits a Pull Request to the original repository.

The original repository remains unchanged until the proposed changes are accepted and merged.

### Forking Workflow

```mermaid
flowchart TD
    A["Original GitHub Repository"] --> B["Create a Fork"]
    B --> C["Repository Copy in Your GitHub Account"]
    C --> D["Clone to Local Machine"]
    D --> E["Make Changes"]
    E --> F["Push Changes to Your Fork"]
    F --> G["Create Pull Request"]
    G --> H["Original Repository Owner Reviews Changes"]
    H --> I["Merge Changes"]
```

## 2. Fork vs Clone

Fork and clone both create copies of a repository, but they work differently.

| Fork | Clone |
|---|---|
| Creates a copy on GitHub. | Creates a copy on your local machine. |
| Usually belongs to your GitHub account. | Stored on your computer. |
| Used for contributing to projects. | Used for local development. |
| Created through GitHub. | Created using `git clone`. |

**Example:**

- Fork: Copy a public project into your GitHub account.
- Clone: Download that forked repository to your computer.

## 3. Creating a Fork on GitHub

Follow these steps:

1. Open the original repository on GitHub.
2. Click the **Fork** button.
3. Select your GitHub account as the owner.
4. Keep the repository name or change it if needed.
5. Click **Create fork**.

GitHub creates a separate repository under your account.

For example:

Original repository:

```text
https://github.com/company/sample-project
```

Your fork:

```text
https://github.com/your-username/sample-project
```

The fork is now available in your GitHub account.

## 4. Cloning a Forked Repository

After creating a fork, clone your fork to your local machine.

Use:

```bash
git clone https://github.com/your-username/sample-project.git
```

Move into the project directory:

```bash
cd sample-project
```

Your local repository is now connected to your fork.

By default, Git names this remote connection `origin`.

Check the remote:

```bash
git remote -v
```

Example output:

```text
origin  https://github.com/your-username/sample-project.git (fetch)
origin  https://github.com/your-username/sample-project.git (push)
```

## 5. Understanding Origin and Upstream

When working with a fork, you usually work with two remote repositories.

**Origin**

- Refers to your forked repository.
- You push your changes to this repository.
- It is usually created automatically when you clone your fork.

**Upstream**

- Refers to the original repository.
- You fetch updates from this repository.
- You use it to keep your fork updated with the original project.

### Repository Relationship

```mermaid
flowchart TD
    A["Original Repository"] -->|"Fork"| B["Your GitHub Fork"]
    B -->|"Clone"| C["Your Local Repository"]
    C -->|"Push changes"| B
    A -->|"Fetch updates"| C
```

Remember:

`origin` and `upstream` are remote names. They are commonly used names, but Git allows you to choose different names.

## 6. Connecting the Original Repository as Upstream

When you clone your fork, Git automatically creates the `origin` remote.

However, the original repository is not automatically added as `upstream`.

Add it manually:

```bash
git remote add upstream https://github.com/company/sample-project.git
```

Check both remote connections:

```bash
git remote -v
```

Example output:

```text
origin    https://github.com/your-username/sample-project.git (fetch)
origin    https://github.com/your-username/sample-project.git (push)

upstream  https://github.com/company/sample-project.git (fetch)
upstream  https://github.com/company/sample-project.git (push)
```

Now your local repository knows about both:

- `origin` – Your fork.
- `upstream` – Original repository.

## 7. Syncing a Fork with the Original Repository

The original repository may receive new commits from other developers.

Your fork will not automatically receive every update.

You need to synchronize your fork with the original repository.

### Step 1: Fetch Updates from Upstream

```bash
git fetch upstream
```

This downloads the latest information and updates remote-tracking branches such as `upstream/main`.

It does not automatically update your local `main` branch.

### Step 2: Switch to Your Main Branch

```bash
git switch main
```

Make sure you do not have unfinished changes that could interfere with the update.

### Step 3: Merge Upstream Changes

```bash
git merge upstream/main
```

This integrates the original repository's latest main branch changes into your local main branch.

### Step 4: Push Updates to Your Fork

```bash
git push origin main
```

Now your fork's main branch is updated with the changes from the original repository.

### Sync Workflow

```mermaid
flowchart TD
    A["Original Repository"] --> B["git fetch upstream"]
    B --> C["upstream/main Updated"]
    C --> D["git switch main"]
    D --> E["git merge upstream/main"]
    E --> F["git push origin main"]
    F --> G["Your Fork Updated"]
```

## 8. What Is a Pull Request (PR)?

A **Pull Request (PR)** is a GitHub feature used to propose changes from one branch to another.

It allows developers to review and discuss changes before merging them into the target branch.

For example:

- You fork a company's repository.
- You create a new branch in your fork.
- You make changes and push that branch.
- You create a Pull Request to the original repository.

The original repository maintainers can review your changes before accepting them.

A Pull Request is a GitHub collaboration feature, not a Git command.

### Pull Request Structure

A Pull Request has two important sides:

- **Source (Head):** The branch containing your proposed changes.
- **Target (Base):** The branch that should receive those changes.

Example:

```text
Source:
your-username/sample-project
feature/add-login

Target:
company/sample-project
main
```

This means you are proposing to merge `feature/add-login` from your fork into the original repository's `main` branch.

## 9. Creating and Submitting a Pull Request

Let's understand the complete workflow with an example.

Assume you want to add a login feature to an open-source project.

### Step 1: Create a Feature Branch

Inside your local repository:

```bash
git switch -c feature/add-login
```

This creates a new branch and switches to it.

### Step 2: Make Your Changes

Create or modify the required project files.

For example:

```text
sample-project/
├── README.md
├── index.php
└── login.php
```

You have added a new `login.php` file.

### Step 3: Commit Your Changes

```bash
git add login.php
```

Create a commit:

```bash
git commit -m "Add login functionality"
```

### Step 4: Push Your Branch to Your Fork

```bash
git push -u origin feature/add-login
```

Your feature branch is now available in your GitHub fork.

### Step 5: Create a Pull Request

1. Open your forked repository on GitHub.
2. Select the feature branch you pushed.
3. Click **Compare & pull request**, if shown.
4. Select the original repository as the base repository.
5. Select `main` as the base branch.
6. Select your fork's `feature/add-login` as the compare branch.
7. Add a meaningful title and description.
8. Click **Create pull request**.

Your Pull Request is now submitted.

## 10. Reviewing and Updating Pull Requests

After submitting a Pull Request, repository maintainers may review your changes.

They may:

- Approve the changes.
- Request modifications.
- Add comments or suggestions.
- Ask questions about the implementation.

### Updating a Pull Request

Suppose the reviewer asks you to correct something in `login.php`.

You can make the required changes in the same local feature branch.

```bash
git switch feature/add-login
```

Edit the file and stage the changes:

```bash
git add login.php
```

Create another commit:

```bash
git commit -m "Fix login validation"
```

Push the updated branch:

```bash
git push origin feature/add-login
```

GitHub automatically updates the existing Pull Request with the new commit.

You do not need to create another Pull Request.

## 11. How Pull Requests Are Merged

After review and approval, a Pull Request can be merged into the target branch.

GitHub commonly provides three merge methods.

### 1. Create a Merge Commit

Combines the source branch changes using a merge commit.

### 2. Squash and Merge

Combines all commits from the Pull Request into one new commit on the target branch.

### 3. Rebase and Merge

Replays the Pull Request commits on top of the target branch, creating a linear history.

The repository maintainers may choose the merge method based on their project workflow and repository settings.

A Pull Request may also require approval or successful automated checks before it can be merged.

## 12. Complete Fork and Pull Request Workflow

The following diagram shows how developers contribute to an existing GitHub project.

```mermaid
flowchart TD
    A["Original Repository"] --> B["Fork Repository"]
    B --> C["Clone Your Fork"]
    C --> D["Add Original as Upstream"]
    D --> E["Create Feature Branch"]
    E --> F["Make Code Changes"]
    F --> G["Commit Changes"]
    G --> H["Push to Your Fork"]
    H --> I["Create Pull Request"]
    I --> J["Code Review"]
    J --> K{"Changes Approved?"}
    K -->|"No"| L["Make Requested Changes"]
    L --> F
    K -->|"Yes"| M["Merge Pull Request"]
    M --> N["Changes Added to Original Repository"]
```

## 13. Common Mistakes

**1. Forgetting to Add Upstream**

Without the original repository as a remote, you cannot directly fetch updates using `upstream`.

**2. Making Changes Directly on Main**

Creating a separate feature branch keeps your work organized and makes Pull Requests easier to review.

**3. Pushing to the Wrong Repository**

Before pushing, check your remote connections:

```bash
git remote -v
```

Make sure `origin` points to your fork.

**4. Creating a Pull Request from the Wrong Branch**

Check that the source branch contains the intended changes and the target branch is the correct branch in the original repository.

**5. Not Syncing Your Fork**

If your fork is outdated, your Pull Request may require additional updates or conflict resolution.

## Key Takeaways

- A fork creates a copy of a repository under your GitHub account.
- A clone creates a local copy on your computer.
- `origin` usually refers to your fork.
- `upstream` usually refers to the original repository.
- `git fetch upstream` retrieves updates from the original repository.
- A Pull Request proposes changes from one branch to another.
- Reviewers can discuss, approve, or request changes before merging.
- Pushing new commits to the same source branch automatically updates its Pull Request.
