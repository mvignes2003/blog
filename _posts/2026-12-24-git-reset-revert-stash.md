---
layout: post
title: "Git Reset, Revert & Stash"
date: 2026-12-24 10:15:00 +0000
categories: [DevOps, Git & GitHub]
tags: [git, reset, revert, stash]
mermaid: true
---

While working with Git, mistakes can happen. You may commit changes too early, make incorrect changes, or need to temporarily switch to another task without losing your current work.

Git provides three useful commands to handle these situations:

- **Git Reset:** Moves the current branch back to an earlier commit.
- **Git Revert:** Creates a new commit that reverses an earlier commit.
- **Git Stash:** Temporarily saves unfinished changes so you can work on something else.

Understanding these commands helps you manage mistakes and unfinished work safely.

## 1. Understanding Git Undo Operations

Imagine you have made three commits:

```text
Commit A → Commit B → Commit C
```

Later, you realize that Commit C contains a mistake.

Git provides different ways to handle this situation.

- Use `git reset` to move the current branch back to an earlier commit.
- Use `git revert` to create a new commit that reverses the changes.
- Use `git stash` to temporarily save changes that are not committed yet.

These commands solve different problems. Choosing the correct one depends on the state of your work.

## 2. Git Reset – Undoing Commits

`git reset` moves the current branch pointer to another commit.

It can also update the staging area and working directory depending on the reset mode.

For example, imagine your commit history looks like this:

```text
A → B → C
        ↑
      HEAD
```

You want to move back to Commit B.

Run:

```bash
git reset HEAD~1
```

After resetting:

```text
A → B
     ↑
   HEAD
```

The current branch now points to Commit B.

Here, `HEAD~1` means the parent of the current commit, which is one commit before HEAD.

Git Reset provides three main modes.

## 3. Git Reset Modes – Soft, Mixed & Hard

Each reset mode handles your changes differently.

### 3.1 Soft Reset

The soft reset moves HEAD to an earlier commit but keeps your changes in the staging area.

Command:

```bash
git reset --soft HEAD~1
```

For example, if you reset the latest commit:

- The latest commit is removed from the current branch history.
- Its changes remain in the staging area.
- You can create a new commit with those changes.

Check the status:

```bash
git status
```

The changes will appear under:

```text
Changes to be committed
```

**When to use it:**

Use soft reset when you want to undo a commit but keep its changes ready for another commit.

### 3.2 Mixed Reset

Mixed reset moves HEAD to an earlier commit and removes the changes from the staging area.

However, the actual file changes remain in your working directory.

Command:

```bash
git reset --mixed HEAD~1
```

This is also the default mode of `git reset`.

You can simply run:

```bash
git reset HEAD~1
```

After the reset:

- The latest commit is removed from the current branch history.
- Changes are removed from the staging area.
- Modified files remain in the working directory.

Check the status:

```bash
git status
```

The changes will appear under:

```text
Changes not staged for commit
```

**When to use it:**

Use mixed reset when you want to undo a commit and review or modify its changes before staging them again.

### 3.3 Hard Reset

Hard reset moves HEAD to an earlier commit and resets both the staging area and working directory.

Command:

```bash
git reset --hard HEAD~1
```

After the reset:

- The latest commit is removed from the current branch history.
- Staged changes are removed.
- Tracked files are restored to match the target commit.

**Important:** Uncommitted changes can be permanently lost when using hard reset. Always check your working directory before running this command.

**When to use it:**

Use hard reset only when you intentionally want to discard changes and return to the state of an earlier commit.

### 3.4 Understanding Reset Modes

The following diagram shows how each mode handles changes.

```mermaid
flowchart TD
    A["git reset"] --> B["--soft"]
    A --> C["--mixed"]
    A --> D["--hard"]

    B --> E["Changes remain staged"]
    C --> F["Changes become unstaged"]
    D --> G["Changes discarded from working tree"]
```

| Reset Mode | Commit History | Staging Area | Working Directory |
|---|---|---|---|
| `--soft` | Moves HEAD backward | Keeps changes staged | Keeps changes |
| `--mixed` | Moves HEAD backward | Removes staged changes | Keeps changes |
| `--hard` | Moves HEAD backward | Resets staging area | Resets tracked files |

**Remember:** Reset changes the current branch history. If the commit was already shared with others, coordinate before rewriting that history.

## 4. Git Revert – Safely Undoing Commits

Sometimes, a commit has already been pushed to GitHub or shared with other developers.

In this situation, rewriting shared history can create problems for other team members.

Git provides `git revert` to undo a commit without removing the original commit from history.

Instead, it creates a new commit that reverses the changes introduced by the selected commit.

For example:

```text
A → B → C
        ↑
    Incorrect changes
```

Run:

```bash
git revert HEAD
```

Git creates a new commit:

```text
A → B → C → D
              ↑
        Revert Commit
```

Here:

- Commit C contains the original changes.
- Commit D reverses the changes introduced by Commit C.
- Both commits remain in the history.

### 4.1 Reverting a Specific Commit

First, find the commit ID:

```bash
git log --oneline
```

Example output:

```text
c3d4e5f Add payment feature
b2c3d4e Fix login validation
a1b2c3d Initial project setup
```

To reverse the payment feature commit:

```bash
git revert c3d4e5f
```

Git creates a new commit that reverses the selected commit.

### 4.2 Handling Revert Conflicts

Sometimes, reverting a commit can cause conflicts because later changes may depend on the changes being reverted.

Check the repository status:

```bash
git status
```

Resolve the conflicting files manually, then stage the resolved files:

```bash
git add .
```

Continue the revert:

```bash
git revert --continue
```

If you want to cancel the revert operation:

```bash
git revert --abort
```

**When to use it:**

Use `git revert` when you want to undo an existing commit, especially on a shared branch such as `main`.

## 5. Git Stash – Temporarily Saving Changes

Imagine you are working on a new feature but suddenly need to fix an urgent bug.

Your current changes are unfinished, and you are not ready to commit them.

Instead of committing incomplete work, you can temporarily save it using `git stash`.

Git Stash stores your local changes so you can return to a clean working directory.

### 5.1 Save Changes Using Git Stash

First, check your current changes:

```bash
git status
```

Save the changes:

```bash
git stash
```

Git temporarily stores the tracked file changes and restores the working directory to a clean state.

You can now switch branches or work on another task.

**Note:** By default, `git stash` does not include untracked files.

To include untracked files:

```bash
git stash push -u -m "Login feature work"
```

The `-u` option includes untracked files, and `-m` adds a descriptive message.

### 5.2 View Stashed Changes

To see all saved stashes:

```bash
git stash list
```

Example output:

```text
stash@{0}: On main: Login feature work
stash@{1}: On main: Update dashboard
```

To inspect the changes in the latest stash:

```bash
git stash show -p stash@{0}
```

The `-p` option displays the saved changes as a patch.

### 5.3 Apply Stashed Changes

To restore changes from a stash without deleting the stash entry:

```bash
git stash apply
```

To apply a specific stash:

```bash
git stash apply stash@{1}
```

The stash remains available even after applying it.

### 5.4 Pop Stashed Changes

To restore the latest stash and remove its entry after successful application:

```bash
git stash pop
```

The difference:

- `git stash apply` restores changes but keeps the stash.
- `git stash pop` restores changes and removes the stash entry if the application succeeds.

### 5.5 Delete Stashed Changes

To remove a specific stash:

```bash
git stash drop stash@{0}
```

To remove all stash entries:

```bash
git stash clear
```

**Warning:** `git stash drop` and `git stash clear` remove saved stash entries. Make sure you no longer need those changes before deleting them.

## 6. Understanding Git Stash Workflow

The following diagram shows how Git Stash helps when you need to switch tasks.

```mermaid
flowchart TD
    A["Working on a feature"] --> B["Unfinished changes"]
    B --> C["git stash"]
    C --> D["Working directory becomes clean"]
    D --> E["Switch to another task"]
    E --> F["Complete urgent work"]
    F --> G["Return to original task"]
    G --> H["git stash pop"]
    H --> I["Continue feature development"]
```

This workflow allows you to temporarily save unfinished changes without creating an unnecessary commit.

## 7. Git Reset vs Revert vs Stash

Although all three commands help manage changes, they have different purposes.

| Feature | Git Reset | Git Revert | Git Stash |
|---|---|---|---|
| Main purpose | Move branch to an earlier commit | Reverse a commit | Temporarily save local changes |
| Works with | Commit history | Existing commits | Uncommitted changes |
| Creates a new commit | No | Yes | No |
| Changes branch history | Yes | No | No |
| Best use | Undo local commits | Undo shared commits safely | Save unfinished work |

**Simple way to remember:**

- `reset` – Move the branch backward.
- `revert` – Create a new commit to reverse changes.
- `stash` – Temporarily save unfinished work.

## 8. Practical Workflows

Let's understand when to use these commands in real development situations.

### Scenario 1: Undo the Latest Commit but Keep Changes Staged

You created a commit but forgot to include another file.

Use:

```bash
git reset --soft HEAD~1
```

Your changes remain staged.

You can add the missing file:

```bash
git add README.md
```

Then create the corrected commit:

```bash
git commit -m "Update application configuration"
```

### Scenario 2: Undo a Commit on a Shared Branch

You pushed an incorrect commit to GitHub, and other developers may already have pulled it.

Find the commit:

```bash
git log --oneline
```

Reverse it:

```bash
git revert <commit-hash>
```

Push the new revert commit:

```bash
git push
```

This preserves the shared commit history.

### Scenario 3: Save Unfinished Work Before Switching Tasks

You are developing a feature but need to fix another issue.

Save your work:

```bash
git stash push -u -m "Feature development"
```

Switch to another branch:

```bash
git switch main
```

After completing the urgent task, return to your feature branch:

```bash
git switch feature/login
```

Restore your changes:

```bash
git stash pop
```

You can now continue your original work.

## 9. Common Mistakes to Avoid

1. **Using `git reset --hard` without checking changes:** It can discard uncommitted tracked file changes.
2. **Using reset on shared commits:** Rewriting shared history can cause problems for other developers.
3. **Confusing reset and revert:** Reset moves the branch pointer; revert creates a new commit.
4. **Assuming stash saves everything:** Untracked files need `-u`, and ignored files need `-a`.
5. **Deleting stashes too early:** Check saved changes before using `drop` or `clear`.
6. **Assuming stash is a backup:** Stash is temporary storage, not a replacement for commits or proper backups.

## 10. Key Takeaways

- `git reset` moves the current branch to an earlier commit.
- `--soft` keeps changes staged.
- `--mixed` keeps changes unstaged.
- `--hard` resets tracked files and can discard uncommitted work.
- `git revert` creates a new commit that reverses an earlier commit.
- `git stash` temporarily saves unfinished changes.
- `git stash apply` restores changes while keeping the stash.
- `git stash pop` restores changes and removes the stash entry after successful application.

Understanding these commands helps developers manage mistakes, protect shared history, and switch between tasks without losing unfinished work.
