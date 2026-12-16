---
layout: post
title: "Archives, Compression & File Transfer"
date: 2026-12-16 11:20:00 +0000
categories: [DevOps, Linux Administration]
tags: [linux, archives, compression]
mermaid: true
---

When working with Linux, you often need to group multiple files, reduce their size, create backups, and transfer them between computers or servers.

Linux provides different commands for these tasks.

In this article, we will learn how to:

- Create archives.
- Compress files.
- Extract archived files.
- Transfer files between systems.

## 1. What Are Archives and Compression?

**Archiving** means combining multiple files and directories into a single file.

**Compression** means reducing the size of files to save storage space and make transfers faster.

For example, imagine you have 10 files. Instead of handling each file separately, you can combine them into one archive.

### Archive vs Compression

| Archiving | Compression |
|---|---|
| Combines multiple files into one file. | Reduces file size. |
| Helps organize and back up files. | Helps save storage space. |
| Example: `tar` | Example: `gzip` |

Some tools, such as `tar`, can work together with compression tools to perform both tasks.

## 2. tar – Create and Extract Archives

The `tar` command is commonly used to combine files and directories into a single archive.

A `.tar` file is an archive that groups files together without necessarily reducing their size.

### Create an Archive

```bash
tar -cvf backup.tar Documents/
```

This creates an archive named `backup.tar` containing the `Documents` directory.

Meaning of the options:

| Option | Meaning |
|---|---|
| `-c` | Creates a new archive. |
| `-v` | Displays the files being processed. |
| `-f` | Specifies the archive filename. |

### View Archive Contents

```bash
tar -tf backup.tar
```

Displays the files and directories stored inside the archive without extracting them.

### Extract an Archive

```bash
tar -xvf backup.tar
```

Extracts the contents of `backup.tar` into the current directory.

The `-x` option means extract.

### Extract into a Specific Directory

```bash
tar -xvf backup.tar -C /home/vignesh/restore/
```

Extracts the archive contents into the specified directory.

The `-C` option specifies the destination directory.

## 3. gzip – Compress Files

The `gzip` command compresses files to reduce their size.

It commonly creates files with the `.gz` extension.

### Compress a File

```bash
gzip application.log
```

This compresses `application.log` and creates:

```text
application.log.gz
```

By default, `gzip` replaces the original file with the compressed file.

### Decompress a File

```bash
gunzip application.log.gz
```

Restores the original file from the compressed file.

### Keep the Original File

```bash
gzip -k application.log
```

The `-k` option keeps the original file while creating the compressed version.

## 4. Create Compressed Archives with tar

You can combine archiving and compression using `tar`.

### Create a gzip-compressed Archive

```bash
tar -czvf backup.tar.gz Documents/
```

This creates a compressed archive containing the `Documents` directory.

Meaning of the options:

| Option | Meaning |
|---|---|
| `-c` | Creates an archive. |
| `-z` | Compresses using gzip. |
| `-v` | Displays processed files. |
| `-f` | Specifies the archive filename. |

### Extract a Compressed Archive

```bash
tar -xzvf backup.tar.gz
```

Extracts the compressed archive.

### View Compressed Archive Contents

```bash
tar -tzf backup.tar.gz
```

Displays the contents without extracting them.

**Important:** `.tar` means an archive, while `.tar.gz` means an archive compressed using gzip.

## 5. zip and unzip – Compress and Extract Files

The `zip` command creates compressed archive files. The `unzip` command extracts them.

Unlike a basic `.tar` archive, ZIP archives also support compression.

### Install zip and unzip

On Ubuntu, you can install them using:

```bash
sudo apt install zip unzip
```

`sudo` runs a command with administrator privileges. `apt` is Ubuntu's package management tool, which we will learn in a later module.

### Create a ZIP File

```bash
zip backup.zip file1.txt file2.txt
```

This creates `backup.zip` containing both files.

### Compress a Directory

```bash
zip -r Documents.zip Documents/
```

The `-r` option includes files and subdirectories recursively.

### Extract a ZIP File

```bash
unzip Documents.zip
```

Extracts the contents into the current directory.

### Extract into a Specific Directory

```bash
unzip Documents.zip -d /home/vignesh/restore/
```

The `-d` option specifies where the files should be extracted.

## 6. scp – Secure File Transfer

The `scp` command transfers files between computers over SSH (Secure Shell).

SSH provides an encrypted connection for securely accessing another computer over a network.

For example, you can transfer a backup from your local computer to a remote Linux server.

### Copy a File to a Remote Server

```bash
scp backup.tar.gz username@192.168.1.100:/home/username/
```

This copies `backup.tar.gz` to the specified directory on the remote server.

### Copy a File from a Remote Server

```bash
scp username@192.168.1.100:/home/username/backup.tar.gz .
```

This downloads the backup file into your current directory.

The `.` represents the current directory.

### Copy a Directory

```bash
scp -r Documents/ username@192.168.1.100:/home/username/
```

The `-r` option copies the directory and its contents.

Replace `username` and `192.168.1.100` with the actual remote server username and IP address.

## 7. rsync – Efficient File Transfer and Synchronization

The `rsync` command transfers and synchronizes files between locations.

It is especially useful when transferring large directories or updating existing backups.

Unlike a simple file copy, `rsync` can identify changes and avoid transferring unchanged file contents unnecessarily.

### Copy a Directory Locally

```bash
rsync -av Documents/ backup/
```

Copies the contents of `Documents/` into `backup/`.

### Transfer Files to a Remote Server

```bash
rsync -av Documents/ username@192.168.1.100:/home/username/Documents/
```

Transfers the contents of `Documents/` to the remote server.

### Useful rsync Options

| Option | Meaning |
|---|---|
| `-a` | Archive mode; preserves important file information and copies directories recursively. |
| `-v` | Displays transfer details. |
| `-z` | Compresses data during transfer. |
| `--delete` | Deletes destination files that are not present in the source. |

**Important:** Be careful with `--delete`. It can remove files from the destination.

## 8. tar vs zip vs gzip vs rsync vs scp

| Command | Main Purpose |
|---|---|
| `tar` | Combines files into an archive. |
| `gzip` | Compresses files. |
| `zip` | Creates compressed ZIP archives. |
| `unzip` | Extracts ZIP archives. |
| `scp` | Securely transfers files between computers. |
| `rsync` | Synchronizes files and directories efficiently. |

## 9. Why Are These Commands Important for DevOps?

These commands are useful when working with Linux servers and applications.

For example:

- `tar` helps create application backups.
- `gzip` helps compress large log files.
- `zip` and `unzip` help handle ZIP archives.
- `scp` helps transfer files between local and remote servers.
- `rsync` helps synchronize application files and backups.

They are commonly used in server administration, application deployment, and backup processes.

## 10. Key Takeaways

- Archiving combines multiple files into one archive.
- Compression reduces file size.
- `tar` creates and extracts archives.
- `gzip` compresses files.
- `zip` and `unzip` handle ZIP archives.
- `scp` transfers files securely between systems.
- `rsync` synchronizes files efficiently.

Understanding these commands helps you manage backups, transfer application files, and work with Linux servers more confidently.
