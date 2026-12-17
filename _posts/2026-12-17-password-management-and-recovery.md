---
layout: post
title: "Password Management & Recovery"
date: 2026-12-17 11:25:00 +0000
categories: [DevOps, Linux Administration]
tags: [linux, password, recovery]
mermaid: true
---

In Linux, every user account can have its own password.

Passwords help protect user accounts and prevent unauthorized access.

As a Linux administrator, you should know how to:

- Change user passwords.
- Reset another user's password.
- Manage the root password.
- Lock and unlock user accounts.
- Set password expiration.
- Recover access when a password is forgotten.

Let's learn how to manage passwords in Linux.

## 1. Understanding Linux Password Management

Linux stores user account information and password information separately.

Two important files are:

**`/etc/passwd`**

Stores basic user account information.

**`/etc/shadow`**

Stores password hashes and password-related information.

A password hash is a protected representation of a password. Linux does not normally store the actual password as plain text.

To view user account information:

```bash
cat /etc/passwd
```

To view password information:

```bash
sudo cat /etc/shadow
```

**Important:** The `/etc/shadow` file contains sensitive information. Normal users cannot read it.

## 2. Changing Your Own Password

Linux provides the `passwd` command to change passwords.

To change your own password:

```bash
passwd
```

Linux will ask for:

1. Your current password.
2. Your new password.
3. Confirmation of your new password.

Example:

```text
Changing password for vignesh.
Current password:
New password:
Retype new password:
passwd: password updated successfully
```

Your password has now been changed.

**Note:** Password characters are not displayed while typing. This is normal Linux behavior.

## 3. Changing Another User's Password

A user with administrator privileges can change another user's password.

For example, to change the password of `developer`:

```bash
sudo passwd developer
```

Linux will ask you to enter a new password for that user.

You do not need to know the user's existing password.

This is useful when:

- A user forgets their password.
- An administrator needs to reset an account.
- A new user needs a password.

## 4. Setting a Root Password

On Ubuntu, the root account is commonly locked by default.

You can set a root password using:

```bash
sudo passwd root
```

Enter and confirm the new root password.

After setting the password, the root account can be used with commands such as:

```bash
su -
```

To return to your normal user:

```bash
exit
```

**Security Note:** Enabling direct root login is not recommended for normal server administration. Using `sudo` is generally safer because administrative actions can be controlled through sudo permissions.

## 5. Locking and Unlocking User Accounts

Sometimes, an administrator may need to prevent a user from authenticating with their password.

Linux provides the `passwd` command for this.

**Lock a user account's password:**

```bash
sudo passwd -l developer
```

**Unlock a user account's password:**

```bash
sudo passwd -u developer
```

To check the password status:

```bash
sudo passwd -S developer
```

You may see status indicators such as:

- `P` – Password is set.
- `L` – Password is locked.
- `NP` – No password is set.

**Important:** Locking a password does not necessarily disable every way of accessing an account. SSH keys and other authentication methods may still work. To completely prevent an account from being used, additional account and access controls may be required.

## 6. Password Expiration with chage

Linux provides a command called `chage` to manage password aging.

Password aging controls how long a password can be used before it must be changed.

To view password aging information:

```bash
sudo chage -l developer
```

You can see information such as:

- Last password change.
- Password expiration date.
- Minimum password age.
- Maximum password age.
- Password warning period.

**Set a password to expire after 90 days:**

```bash
sudo chage -M 90 developer
```

**Require a password change at the next login:**

```bash
sudo chage -d 0 developer
```

**Set a warning period of 7 days:**

```bash
sudo chage -W 7 developer
```

These settings help administrators manage password policies.

## 7. Checking Password Status

You can check whether a user's password is locked or active.

Run:

```bash
sudo passwd -S developer
```

You can also view the account's password aging information:

```bash
sudo chage -l developer
```

These commands are useful when troubleshooting login problems.

## 8. Resetting a Forgotten Password in Ubuntu

What happens if you forget your Ubuntu user password?

If you have access to another administrator account, you can reset the forgotten user's password.

For example:

```bash
sudo passwd vignesh
```

Enter a new password and confirm it.

But what if you have forgotten the password of the only administrator account?

You may need to use Ubuntu Recovery Mode.

### Step 1: Open GRUB Menu

Restart your Ubuntu machine.

Open the GRUB boot menu.

GRUB is the bootloader that allows you to select how Linux starts.

On some systems, holding `Shift` or pressing `Esc` during startup opens the GRUB menu. The exact key depends on the system.

### Step 2: Select Recovery Mode

Choose:

```text
Advanced options for Ubuntu
```

Select a kernel entry that contains:

```text
(recovery mode)
```

### Step 3: Open Root Shell

From the recovery menu, select:

```text
root - Drop to root shell prompt
```

This opens a root shell.

### Step 4: Remount the Filesystem

Recovery mode may mount the root filesystem as read-only.

To make it writable, run:

```bash
mount -o remount,rw /
```

### Step 5: Reset the User Password

For example, to reset the password of `vignesh`:

```bash
passwd vignesh
```

Enter the new password and confirm it.

You should see:

```text
passwd: password updated successfully
```

### Step 6: Restart Ubuntu

Run:

```bash
reboot
```

After restarting, log in using your new password.

**Important Notes:**

- This method requires local console access or an equivalent recovery console.
- It may not work if the disk is encrypted and you cannot unlock it.
- GRUB may be password-protected.
- On a remote server without console access, recovery depends on the hosting provider's rescue or recovery options.
- Do not attempt password recovery on a system you do not own or administer.

## 9. Root Password Recovery

What if you forget the root password?

On Ubuntu, the root account is commonly locked by default.

If you still have access to an administrator account, you can set a new root password:

```bash
sudo passwd root
```

If you have lost access to all administrator accounts, you may need to use the recovery method described above.

From the recovery root shell, you can set a new password for the root account:

```bash
passwd root
```

After setting the password, restart the system.

**Remember:** You do not need to enable a root password just to use administrator privileges. Ubuntu normally uses `sudo` for this purpose.

## 10. Important Security Practices

Follow these practices when managing Linux passwords:

- Use strong and unique passwords.
- Never share administrator passwords.
- Avoid using the root account for everyday work.
- Use `sudo` when administrator privileges are required.
- Lock accounts that should no longer be used.
- Review user accounts regularly.
- Protect the `/etc/shadow` file.
- Use SSH keys for secure remote server access where appropriate.

## 11. Why Password Management Matters in DevOps

DevOps engineers regularly work with Linux servers and multiple user accounts.

Password management is important when:

- Creating accounts for team members.
- Resetting forgotten passwords.
- Managing administrator access.
- Securing production servers.
- Troubleshooting authentication problems.
- Applying account security policies.

Proper password management helps protect servers and applications from unauthorized access.

## Key Takeaways

- `passwd` changes user passwords.
- `sudo passwd username` resets another user's password.
- `sudo passwd root` sets or changes the root password.
- `passwd -l` locks a password.
- `passwd -u` unlocks a password.
- `chage` manages password expiration.
- Recovery Mode can help recover a forgotten local Ubuntu password.
- Use strong passwords and protect administrator access.
