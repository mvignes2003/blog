---
layout: post
title: "Code Reviews and Issues"
date: 2026-12-28 10:10:00 +0000
categories: [DevOps, Git & GitHub]
tags: [github, code-review, issues]
mermaid: true
---

## 1. What Is a Code Review?

A **Code Review** is the process of checking another developer's code before accepting it into a project.

Developers review code to identify mistakes, improve code quality, and make sure the changes follow project standards.

For example:

Imagine a developer adds a login feature to an application.

Before merging the changes, another developer reviews the code to check:

- Whether the login functionality works correctly.
- Whether the code contains errors.
- Whether the implementation follows the project standards.
- Whether the code is easy to understand and maintain.
- Whether the changes introduce security problems.

Code reviews help teams maintain consistent and reliable software.

## 2. Why Code Reviews Are Important

Code reviews are useful for several reasons.

**1. Finding Bugs**

Another developer may identify mistakes that the original developer missed.

**2. Improving Code Quality**

Reviewers can suggest simpler, cleaner, and more maintainable solutions.

**3. Sharing Knowledge**

Team members can understand different parts of the project by reviewing each other's code.

**4. Maintaining Standards**

Reviews help ensure that developers follow common coding practices.

**5. Improving Security**

Reviewers can identify potentially unsafe practices, such as improper input validation or exposed credentials.

## 3. Code Review Process

Code reviews commonly happen through Pull Requests on GitHub.

When a developer creates a Pull Request, other team members can inspect the changes before they are merged.

### Basic Code Review Workflow

```mermaid
flowchart TD
    A["Developer Writes Code"] --> B["Pushes Changes to GitHub"]
    B --> C["Creates Pull Request"]
    C --> D["Reviewer Checks Code"]
    D --> E{"Review Result"}
    E -->|"Changes Requested"| F["Developer Updates Code"]
    F --> C
    E -->|"Approved"| G["Pull Request Can Be Merged"]
    G --> H["Changes Added to Target Branch"]
```

The exact review process depends on the team's rules and repository settings.

## 4. Understanding Pull Request Reviews

GitHub provides different review options when reviewing a Pull Request.

A reviewer can select one of the following:

### 1. Comment

The reviewer provides feedback without approving or requesting changes.

Use this when you want to ask a question or share a suggestion.

### 2. Approve

The reviewer approves the proposed changes.

This indicates that the reviewer considers the changes acceptable.

### 3. Request Changes

The reviewer identifies problems that should be addressed before merging.

The developer can update the code and request another review.

**Important:** Approval does not always mean that a Pull Request can be merged immediately. Repository rules, required checks, and permissions may still apply.

## 5. Review Comments and Suggestions

Reviewers can add comments directly to specific lines of code.

This helps developers understand exactly where an issue exists.

For example, consider this code:

```php
$password = $_POST['password'];
```

A reviewer may leave a comment:

```text
Please validate the request and use the
appropriate password-handling process.
```

The developer can read the comment, understand the suggestion, and update the code.

### Suggestions in GitHub

GitHub also supports code suggestions in review comments.

A reviewer can propose a replacement for a selected section of code.

The developer can apply the suggestion directly through GitHub when the suggestion is supported by the review interface.

This makes small code improvements easier.

## 6. Approving and Requesting Changes

Let's understand how to submit a review on GitHub.

### Step 1: Open a Pull Request

Open the repository and select the Pull Request you want to review.

### Step 2: Open the Files Changed Tab

Click **Files changed**.

GitHub displays the differences between the source and target branches.

### Step 3: Inspect the Changes

Review the modified files and check whether the changes are correct.

### Step 4: Add Review Comments

Move to the relevant code line and add a comment if you find something that needs attention.

### Step 5: Submit Your Review

Click **Review changes** and choose:

- Comment
- Approve
- Request changes

Add a review summary and submit it.

The developer will receive the review feedback through GitHub.

## 7. Resolving Review Conversations

When a reviewer adds comments to a Pull Request, GitHub displays them as review conversations.

The developer can respond to the comments and update the code.

### Example Workflow

Suppose a reviewer finds a problem in `login.php`.

**Reviewer:**

```text
The password validation is missing.
Please add the required validation.
```

**Developer:**

1. Opens the same feature branch locally.
2. Updates `login.php`.
3. Commits the changes.
4. Pushes the updated branch.

```bash
git add login.php
git commit -m "Add password validation"
git push origin feature/add-login
```

The existing Pull Request automatically receives the new commit.

After checking the updated code, the reviewer can review it again.

### Resolving a Conversation

Once the feedback has been addressed, the conversation can be marked as resolved.

This helps the team track which review comments still need attention.

Depending on repository settings and permissions, the reviewer or another authorized participant may resolve the conversation.

## 8. What Are GitHub Issues?

A **GitHub Issue** is used to track tasks, bugs, feature requests, and other work related to a project.

Issues help development teams organize their work and discuss problems in one place.

For example, a project may have these issues:

- Login page is not loading.
- Add password reset functionality.
- Improve application performance.
- Update project documentation.

Each issue has its own discussion where team members can share information and updates.

### Common Uses of Issues

| Issue Type | Purpose |
|---|---|
| Bug | Report a problem in the application. |
| Feature Request | Suggest a new feature. |
| Task | Track a development activity. |
| Documentation | Track missing or incorrect documentation. |

## 9. Creating and Managing Issues

Let's create a new issue in a GitHub repository.

### Step 1: Open the Repository

Go to the required GitHub repository.

### Step 2: Select Issues

Click the **Issues** tab.

### Step 3: Create a New Issue

Click **New issue**.

### Step 4: Add Issue Details

Provide a clear title and description.

Example:

**Title:**

```text
Login page validation is missing
```

**Description:**

```text
The login page currently accepts empty
username and password fields.

Expected behaviour:
The application should validate both
fields before submitting the form.
```

### Step 5: Submit the Issue

Click **Create**.

GitHub creates the issue and assigns it a unique issue number.

For example:

```text
#25 Login page validation is missing
```

Team members can now discuss and work on this issue.

## 10. Issue Labels, Assignees & Milestones

GitHub provides additional features to organize and manage issues.

### Labels

Labels help categorize issues.

Examples:

| Label | Meaning |
|---|---|
| bug | Something is not working correctly. |
| enhancement | An improvement or new feature. |
| documentation | Documentation-related work. |
| help wanted | Additional help is needed. |
| good first issue | Suitable for new contributors. |

A single issue can have multiple labels.

### Assignees

An assignee is the person responsible for working on an issue.

For example:

If a login validation issue is assigned to Developer A, that developer is responsible for handling the task.

### Milestones

A milestone groups related issues and Pull Requests around a target goal or release.

For example:

```text
Milestone: Version 2.0

Issues:
- Login validation
- Password reset
- User profile update
- Dashboard improvements
```

Milestones help teams track progress toward a project goal.

## 11. Linking Issues with Pull Requests

GitHub allows developers to connect Pull Requests with related issues.

This helps teams understand which code changes address a particular issue.

For example:

Suppose issue `#25` describes a missing login validation feature.

While creating a Pull Request, you can include this in its description:

```text
Closes #25
```

When the Pull Request is merged into the repository's default branch, GitHub automatically closes issue `#25`.

Other supported keywords include:

```text
Fixes #25
Resolves #25
```

These keywords work when the Pull Request targets the appropriate repository and default-branch workflow.

You can also mention an issue without automatically closing it:

```text
Related to #25
```

This creates a reference between the Pull Request and the issue.

## 12. Complete Code Review and Issue Management Workflow

Let's understand how a development team can use Issues and Pull Requests together.

Imagine a team is developing an application and discovers that login validation is missing.

### Workflow

```mermaid
flowchart TD
    A["Identify a Problem"] --> B["Create GitHub Issue"]
    B --> C["Assign Issue to Developer"]
    C --> D["Developer Creates Feature Branch"]
    D --> E["Fix the Problem"]
    E --> F["Push Changes"]
    F --> G["Create Pull Request"]
    G --> H["Link Related Issue"]
    H --> I["Reviewer Checks Code"]
    I --> J{"Changes Accepted?"}
    J -->|"No"| K["Developer Updates Code"]
    K --> I
    J -->|"Yes"| L["Merge Pull Request"]
    L --> M["Related Issue Automatically Closes"]
```

This workflow connects task tracking, development, and code review in one process.

## 13. Good Practices for Code Reviews and Issues

### Code Review Best Practices

- Review the actual code changes carefully.
- Keep comments clear and respectful.
- Explain why a change is needed.
- Focus on code quality rather than personal opinions.
- Test important functionality when appropriate.
- Review updated code after requested changes.

### Issue Management Best Practices

- Use clear and meaningful issue titles.
- Explain the problem with enough detail.
- Add suitable labels.
- Assign issues to responsible team members.
- Link related Pull Requests.
- Update issue discussions when progress changes.

## Key Takeaways

- Code reviews help maintain software quality.
- Pull Requests provide a place to review and discuss code changes.
- Reviewers can comment, approve, or request changes.
- Review conversations help track feedback.
- GitHub Issues are used to track bugs, tasks, and feature requests.
- Labels, assignees, and milestones help organize project work.
- Issues can be linked to Pull Requests.
- Keywords such as `Closes`, `Fixes`, and `Resolves` can automatically close linked issues when the Pull Request is merged into the default branch.
