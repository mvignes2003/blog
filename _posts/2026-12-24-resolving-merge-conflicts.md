---
layout: post
title: "Resolving Merge Conflicts"
date: 2026-12-24 10:05:00 +0000
categories: [DevOps, Git & GitHub]
tags: [git, merge-conflicts]
mermaid: true
---

## Introduction

When multiple developers work on the same project, they may sometimes modify the same part of a file.

When Git cannot automatically combine these changes, it reports a **Merge Conflict**.

A merge conflict requires developers to review the changes and decide which version should be kept.

In this article, we will understand why merge conflicts occur and learn how to resolve them using Git commands.

## 1. What is a Merge Conflict?

A merge conflict occurs when Git cannot automatically combine changes from different branches.

For example, imagine two developers working on the same application:

- Developer A changes the login page title.
- Developer B changes the same title differently.

When these changes are merged, Git may not know which version should be used.

This situation creates a merge conflict.

### Simple Conflict Flow

```mermaid
flowchart TD
    A["Create Main Branch"] --> B["Create Feature Branch"]
    B --> C["Developer A Changes File"]
    B --> D["Developer B Changes Same File"]
    C --> E["Merge Changes"]
    D --> E
    E --> F{"Can Git Combine Changes?"}
    F -->|Yes| G["Merge Successful"]
    F -->|No| H["Merge Conflict"]
    H --> I["Resolve Conflict Manually"]
    I --> J["Complete Merge"]
```

## 2. Why Do Merge Conflicts Occur?

Merge conflicts commonly occur when different branches modify the same lines of a file.

Some common situations include:

- Two developers modify the same line differently.
- One developer edits a file while another deletes it.
- Different branches make incompatible changes to the same section.
- Changes are made to the same file in different branches and Git cannot safely combine them.

**Important:** Not every change to the same file creates a conflict. Git can automatically merge many changes when they affect different parts of a file.

## 3. Understanding a Conflict with an Example

Let's understand a merge conflict using a simple project.

Imagine we have a file named `app.txt`.

Initially, it contains:

```text
Application Name: MyApp
Status: Development
```

We create a feature branch:

```bash
git switch -c feature/update-app
```

On the feature branch, change the status:

```text
Application Name: MyApp
Status: Testing
```

Stage and commit the change:

```bash
git add app.txt
git commit -m "Update application status to testing"
```

Now switch back to the main branch:

```bash
git switch main
```

Change the same line differently:

```text
Application Name: MyApp
Status: Production
```

Stage and commit this change:

```bash
git add app.txt
git commit -m "Update application status to production"
```

Now both branches have different changes to the same line.

Try merging the feature branch:

```bash
git merge feature/update-app
```

Git may display an output similar to:

```text
Auto-merging app.txt
CONFLICT (content): Merge conflict in app.txt
Automatic merge failed; fix conflicts and then commit the result.
```

A merge conflict has occurred.

## 4. Understanding Git Conflict Markers

When Git finds a conflict, it adds special markers to the affected file.

Open `app.txt`:

```text
Application Name: MyApp
<<<<<<< HEAD
Status: Production
=======
Status: Testing
>>>>>>> feature/update-app
```

These markers help identify the conflicting changes.

### Meaning of Conflict Markers

| Marker | Meaning |
|---|---|
| `<<<<<<< HEAD` | Start of the current branch's conflicting content |
| `=======` | Separates the two versions |
| `>>>>>>> feature/update-app` | End of the incoming branch's conflicting content |

In this example:

- `HEAD` represents the current branch (`main`).
- The content below `=======` represents the incoming branch's version.
- The conflict markers are added by Git to help us resolve the conflict.

## 5. Resolving Conflicts Manually

Git cannot decide which version is correct because both branches contain different changes.

We must edit the file and choose the final content.

For example, we may decide to keep the production status.

Update `app.txt`:

```text
Application Name: MyApp
Status: Production
```

Or we can combine both changes if the application requires it:

```text
Application Name: MyApp
Status: Production
Previous Status: Testing
```

The correct choice depends on the application's requirements.

**Important:** Remove all conflict markers before completing the merge.

## 6. Checking Conflict Status

After a conflict occurs, Git keeps the merge in progress until the conflicts are resolved or the merge is aborted.

Use:

```bash
git status
```

Example output:

```text
On branch main
You have unmerged paths.

Unmerged paths:
  both modified: app.txt
```

This tells us that `app.txt` still needs conflict resolution.

Git provides different status indicators for unresolved conflicts.

You may also see:

- `UU` – Both branches modified the file.
- `AA` – Both branches added the file.
- `DD` – Both branches deleted the file.

These indicators appear in the short status output for different conflict situations.

## 7. Marking Conflicts as Resolved

After manually editing the conflicting file, we need to tell Git that the conflict has been resolved.

Use:

```bash
git add app.txt
```

This stages the resolved version of the file.

Check the repository status:

```bash
git status
```

The file should no longer appear under unmerged paths.

**Important:** Git does not verify whether your chosen content is logically correct. It only recognizes that you have staged a resolved version.

Always review and test the file before completing the merge.

## 8. Completing the Merge

After resolving and staging all conflicting files, complete the merge by creating a merge commit.

```bash
git commit
```

Git may open the configured text editor with a default merge commit message.

Save and close the editor to complete the commit.

You can also provide a message directly:

```bash
git commit -m "Resolve merge conflict in app.txt"
```

The merge is now completed.

## 9. Aborting a Merge

Sometimes we may want to cancel a merge because the changes are unexpected or we need to review the situation again.

Git provides the `git merge --abort` command.

```bash
git merge --abort
```

This attempts to return the working tree and index to their state before the merge started.

**Important:** If you had uncommitted changes before starting the merge, aborting may not restore them perfectly in every situation. Avoid starting merges with important uncommitted work.

## 10. Practical Merge Conflict Resolution

Let's create a complete example to practice conflict resolution.

### Step 1: Create a Repository

```bash
mkdir conflict-practice
cd conflict-practice
git init
```

### Step 2: Create an Initial File

```bash
echo "Application Status: Development" > app.txt
git add app.txt
git commit -m "Add initial application file"
```

### Step 3: Create a Feature Branch

```bash
git switch -c feature/status-update
```

Change the file:

```bash
echo "Application Status: Testing" > app.txt
```

Commit the change:

```bash
git add app.txt
git commit -m "Update status to testing"
```

### Step 4: Switch Back to Main

```bash
git switch main
```

Change the same file differently:

```bash
echo "Application Status: Production" > app.txt
```

Commit the change:

```bash
git add app.txt
git commit -m "Update status to production"
```

### Step 5: Merge the Feature Branch

```bash
git merge feature/status-update
```

Git reports a merge conflict because both branches changed the same line.

### Step 6: Inspect the Conflict

```bash
cat app.txt
```

Example output:

```text
<<<<<<< HEAD
Application Status: Production
=======
Application Status: Testing
>>>>>>> feature/status-update
```

### Step 7: Edit the File

Replace the conflict content with the final version:

```text
Application Status: Production
```

### Step 8: Stage the Resolved File

```bash
git add app.txt
```

### Step 9: Complete the Merge

```bash
git commit -m "Resolve application status conflict"
```

### Step 10: Verify the Result

```bash
git status
```

Example output:

```text
On branch main
nothing to commit, working tree clean
```

The merge conflict has now been resolved successfully.

## 11. Common Merge Conflict Mistakes

| Mistake | Correct Approach |
|---|---|
| Leaving conflict markers in the file | Remove all markers before staging |
| Choosing a version without reviewing it | Understand both changes before deciding |
| Forgetting to stage resolved files | Use `git add` after resolving |
| Committing before resolving all conflicts | Check `git status` |
| Aborting without considering local changes | Protect uncommitted work before merging |
| Assuming Git checks the correctness of the resolution | Review and test the final code |

## 12. Key Takeaways

- A merge conflict occurs when Git cannot automatically combine changes.
- Conflicts commonly happen when branches modify the same lines differently.
- Git uses conflict markers to identify conflicting content.
- Developers must review and resolve conflicts manually.
- `git status` helps identify unresolved files.
- `git add` marks a resolved file as ready for the merge commit.
- `git commit` completes the merge.
- `git merge --abort` attempts to cancel an ongoing merge.

Understanding merge conflict resolution is important when working with multiple developers and collaborating on shared Git repositories.
