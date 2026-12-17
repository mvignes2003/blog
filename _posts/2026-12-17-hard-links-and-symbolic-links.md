---
layout: post
title: "Hard Links and Symbolic Links"
date: 2026-12-17 10:10:00 +0000
categories: [DevOps, Linux Administration]
tags: [linux, filesystem, links]
mermaid: true
---

In Linux, we can create multiple ways to access the same file without creating separate copies of its contents.

These are called **links**.

Linux provides two main types of links:

- Hard Links
- Symbolic Links (Soft Links)

Let's understand how they work and how to create them.

## 1. What Is a File Link in Linux?

A file link is another way to access a file using a different name or location.

For example, imagine you have a file called:

```text
/home/vignesh/Documents/notes.txt
```

You want to access the same file from another location without copying it.

Linux allows you to create a link for this purpose.

A link does not necessarily create another copy of the original file's contents.

## 2. Understanding Inodes

Before learning about links, we need to understand something called an **inode**.

An inode is a data structure used by Linux to store information about a file.

It contains information such as:

- File permissions
- File owner
- File size
- File timestamps
- Location of the file's data on the filesystem

The inode does not store the file's name or its actual contents.

Each file has an inode number within its filesystem.

You can view a file's inode number using:

```bash
ls -i notes.txt
```

Example output:

```text
123456 notes.txt
```

Here, `123456` is the inode number.

This concept helps us understand how Hard Links work.

## 3. What Is a Hard Link?

A **Hard Link** is another filename that points to the same inode as the original file.

Both filenames access the same file data.

For example:

```bash
touch original.txt
ln original.txt hardlink.txt
```

Here:

- `original.txt` is the original filename.
- `hardlink.txt` is the hard link.
- Both names point to the same inode.

You can check their inode numbers:

```bash
ls -li original.txt hardlink.txt
```

Example output:

```text
123456 -rw-r--r-- 2 vignesh vignesh 0 original.txt
123456 -rw-r--r-- 2 vignesh vignesh 0 hardlink.txt
```

Notice that both files have the same inode number.

**Important:** If you modify the contents using either filename, the changes are visible through the other filename because both refer to the same file data.

You can also delete the original filename:

```bash
rm original.txt
```

The hard link still works because it provides another name for the same inode.

The file data is removed only when its last hard link is deleted and no other references keep it in use.

## 4. What Is a Symbolic Link?

A **Symbolic Link**, also called a Soft Link, is a special file that points to another file or directory using its path.

Think of it like a shortcut.

For example:

```bash
touch original.txt
ln -s original.txt symlink.txt
```

Here:

- `original.txt` is the original file.
- `symlink.txt` is the symbolic link.
- The symbolic link stores the path to the target.

You can view the link using:

```bash
ls -l symlink.txt
```

Example output:

```text
lrwxrwxrwx 1 vignesh vignesh 12 symlink.txt -> original.txt
```

The arrow (`->`) shows the target of the symbolic link.

**Important:** If you modify the target file through the symbolic link, the changes affect the original file.

However, if the original file is deleted or moved, the symbolic link may become broken because its target path is no longer available.

## 5. Hard Link vs Symbolic Link

Let's compare both link types.

| Feature | Hard Link | Symbolic Link |
|---|---|---|
| Points to | Same inode | Target path |
| Inode number | Same as original | Different inode |
| Works with directories | Normally not allowed | Yes |
| Works across filesystems | No | Yes |
| If original name is deleted | Link still works | May become broken |
| If target is moved | Link still works | May become broken |

**Note:** Hard links normally cannot be created for directories because this could create filesystem loops. Symbolic links can point to both files and directories.

## 6. Creating and Removing Links

Let's understand the commands used to manage links.

**Create a Hard Link**

```bash
ln original.txt hardlink.txt
```

Creates another filename for the same inode.

**Create a Symbolic Link**

```bash
ln -s original.txt symlink.txt
```

Creates a symbolic link pointing to the original file.

**Check Links**

```bash
ls -li
```

Displays inode numbers and file details.

**Remove a Link**

```bash
rm hardlink.txt
```

Removes the hard link name.

```bash
rm symlink.txt
```

Removes the symbolic link itself, not its target.

Be careful: Removing a symbolic link does not delete the original file.

## 7. Where Are Links Used in DevOps?

Links are useful in Linux server administration and application deployment.

For example, applications may use symbolic links to switch between different release versions.

Imagine an application has two release directories:

```text
/var/www/releases/
├── release-1/
└── release-2/
```

A symbolic link called `current` can point to the active release.

```bash
ln -s /var/www/releases/release-1 /var/www/current
```

The application can use:

```text
/var/www/current
```

When a new release is ready, the link can be updated to point to the new release.

This helps applications use a consistent path even when the release directory changes.

## 8. Key Takeaways

- A link provides another way to access a file or directory.
- An inode stores important file information.
- A Hard Link is another filename for the same inode.
- A Symbolic Link points to another file or directory using its path.
- Hard links can work even after the original filename is deleted.
- Symbolic links can become broken if their target is removed or moved.
- Symbolic links are commonly used in application deployment.
