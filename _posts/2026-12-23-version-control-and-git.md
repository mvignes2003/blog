---
layout: post
title: "Version Control Systems & Git Introduction"
date: 2026-12-23 12:00:00 +0000
categories: [DevOps, Git & GitHub]
tags: [git, vcs, fundamentals]
mermaid: true
---

## 1. What is Version Control?

When developing software, developers regularly modify source code.

For example, a developer may:
- Add a new feature.
- Fix an existing bug.
- Update application settings.
- Improve existing code.
- Remove unnecessary files.

As a project grows, managing these changes becomes difficult.

Imagine working on a project and saving different copies manually:

```text
my-project/
├── project-final/
├── project-final-updated/
├── project-final-latest/
└── project-final-latest-fixed/
```

This approach creates confusion.

It becomes difficult to identify:
- Which version is correct.
- What changes were made.
- Who modified the files.
- How to return to an earlier version.

**Version Control** solves this problem.

Version Control is a system that records changes made to files over time.

It helps developers track, manage, and recover different versions of a project.

## 2. Why Do We Need Version Control?

Version Control is important when working on software projects individually or as a team.

### 2.1 Track Changes

It records changes made to project files.

Developers can identify what was modified and when it was modified.

### 2.2 Restore Previous Versions

If a new change causes a problem, developers can refer to an earlier version of the project.

### 2.3 Team Collaboration

Multiple developers can work on the same project and combine their changes.

### 2.4 Maintain Project History

Version Control maintains a history of project changes.

This makes it easier to understand how a project has evolved.

### 2.5 Reduce Development Risks

Developers can experiment with new features while keeping the existing project history available.

## 3. What is a Version Control System (VCS)?

A **Version Control System (VCS)** is software that manages and tracks changes to files.

It maintains different versions of a project and helps developers collaborate safely.

A VCS generally supports:

- Change tracking.
- Version history.
- Collaboration.
- Branching.
- Merging.
- Recovery of previous versions.

### Example

Consider a team developing a web application.

Initially, the project contains a login page.

Later:

1. Developer A improves the login page.
2. Developer B adds a registration page.
3. Developer C fixes a validation issue.

A Version Control System helps manage these changes and combine them into the project.

## 4. Types of Version Control Systems

Version Control Systems are commonly divided into three categories.

### 4.1 Local Version Control System

In a Local Version Control System, project versions are maintained on a single computer.

Developers can record changes and access previous versions locally.

```mermaid
flowchart TD
    A[Developer Computer] --> B[Project Files]
    B --> C[Local Version Database]
    C --> D[Version 1]
    C --> E[Version 2]
    C --> F[Version 3]
```

**Advantages:**
- Simple to use.
- Does not require a network connection.
- Maintains local project history.

**Limitations:**
- Collaboration is difficult.
- Project history may be lost if the computer fails.
- Sharing changes between developers is not straightforward.

### 4.2 Centralized Version Control System

A Centralized Version Control System stores the main project repository on a central server.

Developers connect to this server to obtain files and submit their changes.

Examples:
- Apache Subversion (SVN).
- Perforce.

```mermaid
flowchart TD
    S[Central Repository Server]
    A[Developer A] <--> S
    B[Developer B] <--> S
    C[Developer C] <--> S
```

**Advantages:**
- Central location for project files.
- Easier team coordination.
- Centralized access management.

**Limitations:**
- Developers depend on the central server for many version control operations.
- Server failure can interrupt collaboration.
- Network connectivity is generally required to access the central repository.

### 4.3 Distributed Version Control System

A Distributed Version Control System (DVCS) gives each developer a complete copy of the repository, including its version history.

Developers can work locally and share changes with other repositories when needed.

Examples:
- Git.
- Mercurial.

```mermaid
flowchart TD
    R[Shared Remote Repository]
    A[Developer A Repository]
    B[Developer B Repository]
    C[Developer C Repository]
    A <--> R
    B <--> R
    C <--> R
```

**Advantages:**
- Developers can work offline.
- Each developer has a complete repository history.
- Local operations are generally fast.
- Supports flexible collaboration.

**Limitations:**
- Each developer maintains a full repository copy.
- Collaboration requires understanding how changes are shared and combined.
- Large repositories can require significant storage.

## 5. What is Git?

**Git** is a free and open-source Distributed Version Control System.

It was created by Linus Torvalds in 2005 to manage the development of the Linux kernel.

Git helps developers track source code changes, maintain project history, create branches, and combine work from multiple developers.

### Important Features of Git

**1. Distributed Version Control**

Each developer can maintain a complete local repository.

**2. Fast Performance**

Many Git operations happen locally without contacting a remote server.

**3. Branching**

Developers can create separate lines of development for features and bug fixes.

**4. History Tracking**

Git records project changes through commits.

**5. Collaboration**

Developers can share their changes through remote repositories.

**6. Data Integrity**

Git uses cryptographic hashes to identify and verify repository objects.

## 6. How Git Works

Git tracks changes through a sequence of operations.

Consider a developer working on a web application.

The developer modifies a file, prepares the changes, and records them in the repository.

The basic workflow is:

```mermaid
flowchart TD
    A[Create or Modify Files] --> B[Working Directory]
    B --> C[Stage Changes]
    C --> D[Staging Area]
    D --> E[Create Commit]
    E --> F[Local Git Repository]
```

Understanding these stages is important before learning Git commands.

- **Working Directory:** The project files where developers make changes.
- **Staging Area:** The place where selected changes are prepared for the next commit.
- **Local Repository:** The location where Git stores committed project history.

These concepts will be explored in detail in the Git Architecture article.

## 7. What is GitHub?

**GitHub** is a cloud-based platform that hosts Git repositories and provides collaboration tools for software development.

It allows developers to store repositories online, share code, review changes, and manage development work.

Git and GitHub are not the same thing.

- Git is a Version Control System.
- GitHub is a platform that hosts Git repositories and supports collaboration.

### Important GitHub Features

**1. Repository Hosting**

Store and manage Git repositories online.

**2. Pull Requests**

Propose changes and allow team members to review them before merging.

**3. Code Reviews**

Review source code and provide feedback.

**4. Issues**

Track bugs, tasks, and feature requests.

**5. GitHub Actions**

Automate workflows such as testing, building, and deploying applications.

**6. Project Management**

Organize development tasks and track project progress.

## 8. Git vs GitHub

| Feature | Git | GitHub |
|---|---|---|
| Type | Version Control System | Repository Hosting Platform |
| Main Purpose | Track code changes | Host and collaborate on repositories |
| Installation | Installed on a computer | Accessed through website or supported tools |
| Offline Usage | Supports local operations | Website features generally require internet |
| Repository | Local repository | Hosted remote repository |
| Branching | Supported | Provides interface to manage branches |
| Collaboration | Supports sharing through repositories | Provides pull requests and code reviews |

Git can be used without GitHub.

However, GitHub uses Git to provide online repository hosting and collaboration features.

## 9. Git in Real-World DevOps

Git is an important part of modern software development and DevOps workflows.

Consider a team developing and deploying a web application.

```mermaid
flowchart TD
    A[Developer Writes Code] --> B[Git Repository]
    B --> C[Push Changes to GitHub]
    C --> D[CI/CD Pipeline]
    D --> E[Build and Test Application]
    E --> F[Deploy Application]
```

A typical workflow:

1. Developers make changes to application code.
2. Git records the changes.
3. Developers push their commits to GitHub.
4. A CI/CD pipeline can automatically start.
5. The pipeline builds and tests the application.
6. Approved changes can be deployed to an environment.

This helps teams maintain a consistent development and deployment process.

GitHub Actions is one example of a platform that can automate these workflows.

## 10. Key Takeaways

- Version Control tracks changes made to project files over time.
- A Version Control System helps manage project history and collaboration.
- VCS has three common categories: Local, Centralized, and Distributed.
- Git is a free and open-source Distributed Version Control System.
- Git was created by Linus Torvalds in 2005.
- Git supports branching, commits, history tracking, and collaboration.
- GitHub is an online platform for hosting Git repositories and collaborating.
- Git and GitHub are different but commonly used together.
- Git plays an important role in modern DevOps and CI/CD workflows.
