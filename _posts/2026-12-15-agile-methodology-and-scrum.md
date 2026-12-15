---
layout: post
title: "Agile Methodology & Scrum"
date: 2026-12-15 14:40:00 +0000
categories: [DevOps, SDLC & Methodologies]
tags: [agile, scrum, sdlc, software-development]
mermaid: true
---

**Agile** is a software development approach that focuses on building software in small parts, collecting feedback, and improving the product continuously.

Instead of waiting until the entire application is completed, teams develop and deliver smaller working features regularly.

**Scrum** is a framework used by teams to follow Agile principles through short development cycles called Sprints.

---

## 1. What is Agile Methodology?

Agile is an approach where software is developed in small steps instead of building the entire application at once.

Teams regularly review their work, collect feedback, and make improvements.

**Main Characteristics:**

- Develop software in small parts.
- Deliver working features regularly.
- Communicate with team members frequently.
- Collect feedback from users.
- Adapt to changing requirements.

### Example

Imagine developing an online shopping website.

Instead of waiting until the entire website is completed:

- First, develop user registration and login.
- Next, develop product listing.
- Then, develop the shopping cart.
- Finally, develop payment functionality.

After each development cycle, the team can review the completed features and improve them.

---

## 2. What is Scrum?

Scrum is a framework that helps teams organize and manage their work using short development cycles.

These cycles are called **Sprints**.

A Sprint is a fixed period, usually one to four weeks, during which the team works to complete selected tasks.

### Important Scrum Roles

**1. Product Owner**

Decides which features are important and manages the list of work that needs to be completed.

**2. Scrum Master**

Helps the team follow Scrum practices and removes obstacles that affect the team's progress.

**3. Developers**

Work together to design, build, and test the required features.

### Important Scrum Activities

- **Sprint Planning:** The team decides what work to complete during the Sprint.
- **Daily Scrum:** A short daily meeting to discuss progress and identify problems.
- **Sprint Review:** The team shows the completed work and collects feedback.
- **Sprint Retrospective:** The team discusses what went well and what can be improved.

---

## 3. How Does a Scrum Sprint Work?

```mermaid
flowchart TD
    A[Product Backlog] --> B[Sprint Planning]
    B --> C[Sprint]
    C --> D[Daily Scrum]
    D --> C
    C --> E[Working Software]
    E --> F[Sprint Review]
    F --> G[Sprint Retrospective]
    G --> B
```

A Sprint helps the team complete a small amount of planned work, review the result, and improve the next cycle.

---

## 4. Agile vs Waterfall

| Aspect | Waterfall | Agile |
|---|---|---|
| Development | Sequential stages | Small development cycles |
| Requirements | Usually defined early | Can change during development |
| Delivery | Usually after major stages are completed | Working features delivered regularly |
| Feedback | Often collected at specific stages | Collected frequently |
| Flexibility | Less flexible | More flexible |
| Testing | Often follows development stages | Testing can happen throughout development |

---

## 5. Key Takeaways

- Agile focuses on flexibility, collaboration, and continuous improvement.
- Software is developed in smaller parts.
- Scrum is a framework used to organize Agile work.
- A Sprint is a short development cycle.
- Scrum includes defined roles and regular team activities.
- Regular feedback helps teams improve the software.
