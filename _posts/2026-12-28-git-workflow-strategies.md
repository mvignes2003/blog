---
layout: post
title: "Git Workflows: Git Flow & Trunk-Based Development"
date: 2026-12-28 10:20:00 +0000
categories: [DevOps, Git & GitHub]
tags: [git, workflows, git-flow, trunk-based]
mermaid: true
---

## 1. What Is a Git Workflow?

A **Git Workflow** is a set of rules and practices that developers follow when working with Git branches and commits.

It defines how developers create branches, make changes, collaborate, review code, and merge changes into the main codebase.

When multiple developers work on the same project, following a common workflow helps everyone work in an organized way.

For example, a development team may follow these steps:

1. Create a branch for a new feature.
2. Make the required code changes.
3. Commit the changes.
4. Push the branch to GitHub.
5. Create a Pull Request.
6. Review and merge the changes.

Different teams use different Git workflows depending on their project size, release process, and development requirements.

Two commonly discussed workflows are:

- Git Flow
- Trunk-Based Development

## 2. Why Are Git Workflows Important?

Without a proper workflow, developers may face problems when working together.

For example:

- Developers may make changes directly to the main branch.
- Multiple developers may introduce conflicting changes.
- Release preparation may become difficult.
- Bug fixes may get mixed with unfinished features.
- Team members may follow different branching practices.

Git workflows provide a common approach to managing these activities.

**Benefits:**

- Better collaboration between developers.
- Organized branch management.
- Easier code reviews.
- More predictable releases.
- Reduced integration problems.
- Clearer development processes.

## 3. Understanding Git Flow

**Git Flow** is a branching strategy that organizes development using multiple long-running and short-lived branches.

It was introduced by Vincent Driessen in 2010.

Git Flow is commonly used in projects that follow scheduled or version-based software releases.

It separates ongoing development, release preparation, and production bug fixes into different branches.

Git Flow mainly uses five branch types:

1. Main
2. Develop
3. Feature
4. Release
5. Hotfix

## 4. Git Flow Branch Types

Let's understand the purpose of each branch.

### 1. Main Branch

The `main` branch contains the official production-ready code.

When a new version is released, the release commit is merged into `main` and usually receives a version tag.

Example:

```text
main
 ├── v1.0.0
 ├── v1.1.0
 └── v2.0.0
```

### 2. Develop Branch

The `develop` branch is used to integrate completed features for the next release.

Developers generally create feature branches from `develop`.

Completed feature branches are merged back into `develop`.

### 3. Feature Branch

Feature branches are used to develop new functionality.

They are usually created from `develop`.

Example branch names:

```text
feature/user-login
feature/payment-integration
feature/dashboard
```

After completing a feature, the branch is merged back into `develop`.

### 4. Release Branch

A release branch is created from `develop` when the team is preparing a new version.

It is used for final testing, bug fixes, and release-related changes.

Example:

```text
release/1.2.0
```

After preparation, it is merged into both `main` and `develop`.

### 5. Hotfix Branch

A hotfix branch is created from `main` to fix an urgent problem in the production version.

Example:

```text
hotfix/fix-login-error
```

After completing the fix, it is merged into `main` and `develop`.

## 5. Git Flow Development Process

Let's understand how developers work with Git Flow.

### Step 1: Create the Develop Branch

The team starts by creating a `develop` branch from `main`.

```bash
git switch main
git switch -c develop
```

### Step 2: Create a Feature Branch

A developer creates a branch for a new feature.

```bash
git switch develop
git switch -c feature/user-login
```

### Step 3: Develop the Feature

The developer writes the required code and commits the changes.

```bash
git add .
git commit -m "Add user login feature"
```

### Step 4: Merge the Feature

After completing the feature and passing the required review, merge it into `develop`.

```bash
git switch develop
git merge feature/user-login
```

The feature branch can then be deleted if it is no longer needed.

```bash
git branch -d feature/user-login
```

### Git Flow Feature Development

```mermaid
flowchart TD
    A["main"] --> B["develop"]
    B --> C["Create Feature Branch"]
    C --> D["Develop Feature"]
    D --> E["Review and Test"]
    E --> F["Merge into develop"]
    F --> G["Next Feature"]
```

## 6. Git Flow Release and Hotfix Workflow

Git Flow also defines how teams prepare releases and fix production problems.

### Release Workflow

When the team is ready to prepare a new version, it creates a release branch from `develop`.

Example:

```bash
git switch develop
git switch -c release/1.2.0
```

The team performs final testing and makes release-related corrections.

After preparation, merge the release branch into `main`.

```bash
git switch main
git merge release/1.2.0
```

Create a version tag:

```bash
git tag -a v1.2.0 -m "Release version 1.2.0"
```

The release branch should also be merged back into `develop` so that release fixes are included in ongoing development.

```bash
git switch develop
git merge release/1.2.0
```

### Hotfix Workflow

Suppose a critical login problem is discovered in the production application.

The team creates a hotfix branch from `main`.

```bash
git switch main
git switch -c hotfix/fix-login-error
```

After fixing the problem:

```bash
git add .
git commit -m "Fix production login error"
```

Merge the fix into `main`:

```bash
git switch main
git merge hotfix/fix-login-error
```

Then merge the same fix into `develop`:

```bash
git switch develop
git merge hotfix/fix-login-error
```

This ensures the production fix is also included in future development.

### Git Flow Release and Hotfix Structure

```mermaid
flowchart TD
    A["develop"] --> B["release/1.2.0"]
    B --> C["Final Testing"]
    C --> D["main"]
    C --> E["develop"]
    D --> F["Production Release"]

    D --> G["hotfix/fix-login-error"]
    G --> H["Fix Production Bug"]
    H --> I["Merge into main"]
    H --> J["Merge into develop"]
```

## 7. Understanding Trunk-Based Development

**Trunk-Based Development** is a development approach where developers frequently integrate small changes into a shared main branch called the trunk.

The trunk is commonly named `main` or `master`.

Instead of maintaining many long-running branches, developers use short-lived feature branches or commit directly to the trunk, depending on the team's practices.

The main idea is to integrate changes frequently rather than keeping separate branches for long periods.

### Key Characteristics

- One shared main development branch.
- Small and frequent code changes.
- Short-lived feature branches when needed.
- Frequent integration into the trunk.
- Automated testing and CI checks.
- Continuous feedback from the development process.

This approach helps teams detect integration problems earlier.

## 8. Short-Lived Feature Branches

In Trunk-Based Development, developers may use short-lived feature branches.

These branches are created for small changes and merged back into the trunk quickly.

Example:

```text
feature/fix-login
feature/update-dashboard
feature/add-validation
```

Unlike workflows that keep feature branches open for long periods, these branches should remain short-lived.

### Example

Suppose a developer wants to add input validation.

Create a branch:

```bash
git switch main
git switch -c feature/add-validation
```

Make a small change and commit it:

```bash
git add .
git commit -m "Add input validation"
```

Push the branch:

```bash
git push -u origin feature/add-validation
```

After review and successful checks, merge it into `main`.

The feature branch can then be deleted.

The goal is to avoid keeping changes separate for too long.

## 9. Trunk-Based Development Workflow

The following diagram shows a simplified Trunk-Based Development process.

```mermaid
flowchart TD
    A["Shared Main Branch"] --> B["Create Short-Lived Branch"]
    B --> C["Make Small Changes"]
    C --> D["Run Automated Tests"]
    D --> E["Create Pull Request"]
    E --> F["Review Changes"]
    F --> G["Merge into Main"]
    G --> H["Continuous Integration"]
    H --> A
```

Some teams commit directly to the trunk instead of creating feature branches.

In both approaches, the goal is to keep the main branch integrated and healthy.

## 10. Git Flow vs Trunk-Based Development

Both approaches help teams organize development, but their branching strategies are different.

| Git Flow | Trunk-Based Development |
|---|---|
| Uses multiple branch types. | Focuses on one shared trunk. |
| Has a separate develop branch. | Main branch is the central integration branch. |
| Feature branches may remain open longer. | Feature branches are short-lived. |
| Uses release branches. | Usually avoids long-lived release branches. |
| Suitable for scheduled release processes. | Common in teams that integrate and release frequently. |
| More branch management. | Less branch management. |

### Visual Comparison

**Git Flow:**

```mermaid
flowchart TD
    A["main"] --> B["develop"]
    B --> C["feature/A"]
    B --> D["feature/B"]
    C --> E["develop"]
    D --> E
    E --> F["release"]
    F --> A
```

**Trunk-Based Development:**

```mermaid
flowchart TD
    A["main / Trunk"] --> B["Short-Lived Feature Branch"]
    B --> C["Small Code Changes"]
    C --> D["Merge into Trunk"]
    D --> A
```

## 11. Choosing the Right Git Workflow

The right workflow depends on how a team develops, tests, and releases its software.

### When to Use Git Flow

Git Flow may be suitable when:

- The project follows planned release versions.
- Multiple versions need separate maintenance.
- Release preparation requires a dedicated testing period.
- The team needs a structured release and hotfix process.

### When to Use Trunk-Based Development

Trunk-Based Development may be suitable when:

- Developers integrate changes frequently.
- Automated testing is available.
- CI/CD pipelines provide quick feedback.
- The team wants to reduce long-running branches.
- Small changes can be safely integrated into the main branch.

Neither workflow is universally better.

Teams should choose a workflow that matches their development process and release requirements.

## 12. Common Git Workflow Best Practices

Regardless of the workflow, follow these practices:

**1. Use Meaningful Branch Names**

Examples:

```text
feature/user-registration
bugfix/login-error
hotfix/payment-failure
```

**2. Keep Changes Small**

Smaller changes are easier to understand, test, and review.

**3. Avoid Long-Lived Feature Branches**

Long-running branches can create larger integration problems.

**4. Review Code Before Merging**

Use Pull Requests and code reviews to maintain code quality.

**5. Automate Testing**

Run automated tests before accepting changes into the main branch.

**6. Protect Important Branches**

Use GitHub branch protection rules or repository rulesets to control how changes enter important branches.

**7. Keep Main Stable**

The main branch should remain in a state that the team can build and test reliably.

## Key Takeaways

- A Git workflow defines how developers manage branches and collaborate.
- Git Flow uses main, develop, feature, release, and hotfix branches.
- Git Flow separates development, release preparation, and production fixes.
- Trunk-Based Development focuses on frequent integration into one shared trunk.
- Short-lived feature branches help reduce integration delays.
- Automated testing and continuous integration support both workflows.
- Teams should choose a workflow based on their release process and development requirements.
