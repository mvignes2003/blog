---
layout: post
title: "Git Tags and Releases"
date: 2026-12-24 10:20:00 +0000
categories: [DevOps, Git & GitHub]
tags: [git, tags, releases]
mermaid: true
---

# Git Tags and Releases

When developing software, we make many commits to track changes in a project.

However, commits alone are not always enough to identify important versions of an application.

For example, when an application is ready for its first stable release, developers may want to mark that specific version as `v1.0.0`.

Git provides **Tags** to mark important points in the project's history. Platforms like GitHub also provide **Releases** to publish these versions with descriptions and downloadable files.

In this article, we will learn how to create, manage, and publish Git tags and releases.

## 1. What Are Git Tags?

A Git tag is a reference that points to a specific commit in a repository.

Developers commonly use tags to identify important versions of an application, such as:

- `v1.0.0` – First stable release.
- `v1.1.0` – New features added.
- `v1.1.1` – Bug fixes.
- `v2.0.0` – Major update.

Unlike branches, tags are generally used to mark a specific point in the project's history rather than track ongoing development.

### Example

Imagine a project with several commits:

```text
A → B → C → D → E
        ↑       ↑
      v1.0.0  v1.1.0
```

Here:

- `v1.0.0` points to Commit C.
- `v1.1.0` points to Commit E.

These tags help developers identify which commit represents a particular release.

## 2. Types of Git Tags

Git supports two main types of tags:

1. Lightweight Tags
2. Annotated Tags

### 2.1 Lightweight Tags

A lightweight tag is a simple reference to a commit.

It does not store additional tag information such as a message, tagger name, or tag date.

Create a lightweight tag:

```bash
git tag v1.0.0
```

This creates a tag for the current commit.

To tag a specific commit:

```bash
git tag v1.0.0 <commit-hash>
```

Lightweight tags are useful for simple references within a repository.

### 2.2 Annotated Tags

An annotated tag stores additional information about the release.

It includes:

- Tagger name and email.
- Tag creation date.
- Tag message.
- Reference to the tagged commit.

Create an annotated tag:

```bash
git tag -a v1.0.0 -m "First stable release"
```

To tag a specific commit:

```bash
git tag -a v1.0.0 <commit-hash> -m "First stable release"
```

Annotated tags are commonly preferred for official software releases because they contain additional release information.

### Lightweight vs Annotated Tags

| Feature | Lightweight Tag | Annotated Tag |
|---|---|---|
| Structure | Simple reference | Tag object |
| Tag message | No | Yes |
| Tagger information | No separate tag metadata | Yes |
| Creation date | No separate tag metadata | Yes |
| Common use | Temporary or simple references | Official releases |

## 3. Listing and Viewing Git Tags

After creating tags, you can list and inspect them.

### 3.1 List All Tags

```bash
git tag
```

Example output:

```text
v1.0.0
v1.1.0
v1.1.1
v2.0.0
```

### 3.2 Search Tags Using a Pattern

To display tags matching a particular pattern:

```bash
git tag -l "v1.*"
```

Example output:

```text
v1.0.0
v1.1.0
v1.1.1
```

### 3.3 View Tag Information

To inspect an annotated tag:

```bash
git show v1.0.0
```

This displays the tag information and the commit associated with it.

For a lightweight tag, Git displays the referenced commit and its details.

## 4. Sharing Git Tags with Remote Repositories

Creating a tag locally does not automatically upload it to GitHub.

You must push tags to the remote repository.

### 4.1 Push a Specific Tag

To push one tag:

```bash
git push origin v1.0.0
```

This uploads the specified tag to the remote repository.

### 4.2 Push All Tags

To upload all local tags:

```bash
git push origin --tags
```

This pushes all local tags that are not already present on the remote.

**Important:** Push only the tags you intend to publish. Avoid uploading temporary or unfinished tags.

### 4.3 Check Remote Tags

To list tags available on the remote repository:

```bash
git ls-remote --tags origin
```

This displays tag references available on the remote.

## 5. Deleting Git Tags

Sometimes, a tag may be created with an incorrect version number or may no longer be needed.

Git allows you to delete tags locally and remotely.

### 5.1 Delete a Local Tag

```bash
git tag -d v1.0.0
```

This removes the tag from your local repository.

It does not delete the associated commit.

### 5.2 Delete a Remote Tag

To delete a tag from the remote repository:

```bash
git push origin --delete v1.0.0
```

This removes the tag from the remote repository.

**Note:** Deleting a remote tag affects other developers who use that tag. Coordinate with your team before removing published release tags.

## 6. Checking Out a Specific Tag

Sometimes, you may need to inspect or test an older version of an application.

You can switch to a specific tag:

```bash
git switch --detach v1.0.0
```

This places your repository in a **detached HEAD state**.

It means HEAD points directly to the tagged commit instead of a branch.

You can inspect the older version, run tests, or troubleshoot issues.

If you want to make new changes based on that version, create a branch:

```bash
git switch -c hotfix/v1.0.1
```

Now you can make changes and commit them on the new branch.

## 7. Semantic Versioning

Software projects often follow a versioning system called **Semantic Versioning (SemVer)**.

It uses three numbers:

```text
MAJOR.MINOR.PATCH
```

Example:

```text
v1.4.2
```

Each number has a specific meaning.

### 7.1 Major Version

The major version increases when changes introduce incompatibility with earlier versions.

Example:

```text
v1.4.2 → v2.0.0
```

This may happen when existing functionality or APIs change in a way that requires users to update their applications.

### 7.2 Minor Version

The minor version increases when new functionality is added without breaking existing compatibility.

Example:

```text
v1.4.2 → v1.5.0
```

This represents a new feature or improvement.

### 7.3 Patch Version

The patch version increases when backward-compatible bug fixes are released.

Example:

```text
v1.4.2 → v1.4.3
```

This may include fixing a login issue or correcting a small application bug.

### Semantic Versioning Diagram

```mermaid
flowchart TD
    A["Semantic Versioning"] --> B["MAJOR"]
    A --> C["MINOR"]
    A --> D["PATCH"]

    B --> E["Breaking changes"]
    C --> F["New compatible features"]
    D --> G["Bug fixes"]
```

### Versioning Example

Imagine an application is released for the first time.

| Version | Description |
|---|---|
| `v1.0.0` | First stable release |
| `v1.1.0` | Added a new feature |
| `v1.1.1` | Fixed a bug |
| `v1.2.0` | Added another feature |
| `v2.0.0` | Introduced breaking changes |

**Remember:** Version numbers should follow the project's compatibility rules. Not every small code change requires a new version.

## 8. What Are GitHub Releases?

Git tags mark specific commits in Git history.

A GitHub Release is a publishing feature built around a Git tag.

It allows developers to provide release information to users.

A GitHub Release can include:

- Version number.
- Release title.
- Release notes.
- Changes and bug fixes.
- Downloadable application files.
- Source code archives.

For example, when releasing `v1.0.0`, developers can publish a release explaining the new features and providing the application package.

### Git Tag vs GitHub Release

| Git Tag | GitHub Release |
|---|---|
| Marks a specific commit | Publishes a version of the project |
| Created using Git commands | Created through GitHub |
| Identifies a version | Provides information about that version |
| Can exist locally or remotely | Hosted on GitHub |

A GitHub Release is associated with a tag. Creating a tag alone does not automatically publish a GitHub Release.

## 9. Creating a GitHub Release

Let's understand how to publish a release using the GitHub website.

### Step 1: Open Your Repository

Open your project repository on GitHub.

### Step 2: Navigate to Releases

Open the **Releases** section of your repository.

You can find it under the repository's release area, depending on the GitHub interface.

### Step 3: Create a New Release

Click **Draft a new release**.

### Step 4: Select or Create a Tag

Choose an existing tag, such as:

```text
v1.0.0
```

You can also create a new tag while drafting the release.

### Step 5: Add Release Information

Provide a release title:

```text
Version 1.0.0 – First Stable Release
```

Add release notes describing the changes.

Example:

```text
## What's New

- Added user authentication.
- Added dashboard functionality.
- Improved application performance.

## Bug Fixes

- Fixed login validation issues.
- Corrected dashboard display problems.
```

### Step 6: Publish the Release

Review the details and click **Publish release**.

Your release will now be available on GitHub.

## 10. Practical Workflow – Creating and Publishing a Release

Let's follow a simple workflow for releasing a completed application version.

Imagine you have finished developing the first stable version of an application.

### Step 1: Check the Current Branch

```bash
git branch --show-current
```

Make sure you are on the intended release branch, such as `main`.

### Step 2: Check the Working Directory

```bash
git status
```

Make sure all intended changes have been committed.

### Step 3: Create an Annotated Tag

```bash
git tag -a v1.0.0 -m "First stable release"
```

This creates an annotated tag for the current commit.

### Step 4: Verify the Tag

```bash
git show v1.0.0
```

Check that the tag points to the correct commit.

### Step 5: Push the Tag to GitHub

```bash
git push origin v1.0.0
```

The tag is now available in the remote repository.

### Step 6: Publish the GitHub Release

Open the repository on GitHub and create a release using the `v1.0.0` tag.

Add the release title and notes, then publish it.

### Complete Release Workflow

```mermaid
flowchart TD
    A["Complete Application Development"] --> B["Commit Final Changes"]
    B --> C["Create Annotated Git Tag"]
    C --> D["Verify Tag"]
    D --> E["Push Tag to GitHub"]
    E --> F["Create GitHub Release"]
    F --> G["Publish Release"]
```

This workflow helps teams identify and publish stable versions of their applications.

## 11. Common Mistakes to Avoid

1. **Forgetting to push tags:** Local tags are not automatically available on GitHub.
2. **Using incorrect version numbers:** Follow a consistent versioning strategy.
3. **Creating tags on the wrong commit:** Always verify the commit before publishing a release.
4. **Confusing tags and branches:** Tags identify specific commits, while branches move forward as new commits are added.
5. **Deleting published tags without coordination:** Other developers may already depend on those tags.
6. **Assuming a tag is a complete backup:** A tag identifies a commit but does not independently back up your repository or release files.

## 12. Key Takeaways

- Git tags identify important commits in a repository.
- Lightweight and annotated tags are the two main tag types.
- Annotated tags are commonly used for official releases.
- `git tag` lists and creates tags.
- `git push origin <tag>` uploads a specific tag.
- `git tag -d` deletes a local tag.
- `git push origin --delete <tag>` deletes a remote tag.
- Semantic Versioning follows `MAJOR.MINOR.PATCH`.
- GitHub Releases help publish versions with release notes and downloadable files.

Git tags and releases help developers organize software versions, track important milestones, and publish stable application updates.
