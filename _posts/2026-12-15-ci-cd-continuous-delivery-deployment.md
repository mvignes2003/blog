---
layout: post
title: "CI, Continuous Delivery & Continuous Deployment"
date: 2026-12-15 15:15:00 +0000
categories: [DevOps, DevOps Culture & Lifecycle]
tags: [ci, cd, continuous-integration, continuous-delivery, continuous-deployment]
mermaid: true
---

In software development, developers regularly make changes to application code.

These changes need to be checked, tested, and delivered safely.

**CI/CD** is a set of practices used to automate parts of this process.

CI/CD stands for:

- Continuous Integration (CI)
- Continuous Delivery (CD)
- Continuous Deployment (CD)

Let's understand each one.

---

## 1. What is Continuous Integration (CI)?

Continuous Integration means developers regularly combine their code changes into a shared project.

Whenever new changes are submitted, an automated process can build the application and run tests.

This helps identify errors early.

**Example:**

1. A developer updates the login feature.
2. The developer submits the code changes.
3. An automated process builds the application.
4. Automated tests check whether the changes work correctly.
5. The team receives the test results.

**Main Goal:** Find problems early and keep the shared code in a working condition.

---

## 2. What is Continuous Delivery?

Continuous Delivery means application changes are automatically built and tested, then kept ready for release.

The application can be deployed to production when the team approves the release.

**Example:**

1. A developer submits new code.
2. The application is built automatically.
3. Automated tests are completed.
4. The application is prepared for production.
5. The team approves the release.
6. The application is deployed.

**Main Goal:** Keep software ready for release whenever needed.

---

## 3. What is Continuous Deployment?

Continuous Deployment takes automation one step further.

After code changes pass the required automated checks, they are automatically deployed to the production environment without requiring a separate manual release approval.

**Example:**

1. A developer submits new code.
2. The application is built automatically.
3. Automated tests are completed.
4. If all checks pass, the changes are automatically deployed to production.

**Main Goal:** Automatically release successful changes to users.

---

## 4. CI vs Continuous Delivery vs Continuous Deployment

| Aspect | Continuous Integration | Continuous Delivery | Continuous Deployment |
|---|---|---|---|
| Main Focus | Integrating and testing code | Keeping software ready for release | Automatically releasing software |
| Automated Build | Yes | Yes | Yes |
| Automated Testing | Commonly used | Commonly used | Commonly used |
| Production Deployment | Not required | Usually requires approval | Automatic after checks pass |
| Main Goal | Find problems early | Prepare releases | Release changes automatically |

---

## 5. CI/CD Workflow

```mermaid
flowchart TD
    A[Developer Writes Code] --> B[Submit Code Changes]
    B --> C[Build Application]
    C --> D[Automated Testing]
    D --> E{Tests Successful?}
    E -->|No| F[Fix the Problems]
    F --> A
    E -->|Yes| G[Prepare Release]
    G --> H[Deployment Approval or Automatic Release]
    H --> I[Production Environment]
```

The exact workflow depends on whether the team uses Continuous Delivery or Continuous Deployment.

---

## 6. Why is CI/CD Important?

- Reduces repetitive manual work.
- Helps identify errors early.
- Makes software releases more consistent.
- Reduces deployment effort.
- Helps teams deliver updates more frequently.

---

## 7. Key Takeaways

- CI stands for Continuous Integration.
- Continuous Delivery keeps software ready for release.
- Continuous Deployment automatically releases successful changes to production.
- Automated building and testing are important parts of CI/CD.
- CI/CD helps improve software delivery speed and reliability.
