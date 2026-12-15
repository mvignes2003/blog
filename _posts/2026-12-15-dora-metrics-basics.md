---
layout: post
title: "DORA Metrics Basics"
date: 2026-12-15 15:20:00 +0000
categories: [DevOps, DevOps Culture & Lifecycle]
tags: [dora, metrics, devops, performance]
mermaid: false
---

DevOps teams need to understand how effectively they deliver and maintain software.

**DORA Metrics** are measurements used to understand software delivery performance and reliability.

DORA stands for **DevOps Research and Assessment**.

These metrics help teams identify areas that need improvement.

---

## 1. What are the Four DORA Metrics?

### 1. Deployment Frequency

Deployment Frequency measures how often an organization successfully releases application changes to production.

**Example:**

If a team deploys application updates several times a week, its deployment frequency is higher than a team that releases only once every few months.

**Purpose:** Understand how frequently the team delivers changes.

### 2. Lead Time for Changes

Lead Time for Changes measures how long it takes for a code change to move from being committed to being successfully deployed to production.

**Example:**

A developer submits a code change on Monday, and it reaches production on Wednesday.

The lead time for that change is approximately two days.

**Purpose:** Understand how quickly code changes reach users.

### 3. Change Failure Rate

Change Failure Rate measures the percentage of production deployments that cause failures and require intervention.

**Example:**

A team completes 20 production deployments. If 2 deployments cause production failures that require a fix or rollback, the change failure rate is 10%.

**Calculation:**

Change Failure Rate = (Failed Deployments / Total Deployments) × 100

**Purpose:** Understand how reliably the team releases changes.

### 4. Failed Deployment Recovery Time

Failed Deployment Recovery Time measures how long it takes to recover from a deployment failure that affects users.

**Example:**

If a production deployment causes an application problem and the team restores normal service in 30 minutes, the recovery time is 30 minutes.

**Purpose:** Understand how quickly the team can recover from deployment problems.

---

## 2. DORA Metrics Summary

| Metric | What Does It Measure? |
|---|---|
| Deployment Frequency | How often software is deployed |
| Lead Time for Changes | How quickly code changes reach production |
| Change Failure Rate | How often deployments cause failures |
| Failed Deployment Recovery Time | How quickly deployment failures are recovered |

---

## 3. Why are DORA Metrics Important?

- Help teams understand software delivery performance.
- Identify delays in the development and deployment process.
- Measure the reliability of software releases.
- Help teams improve recovery from failures.
- Support continuous improvement.

---

## 4. Key Takeaways

- DORA metrics help measure software delivery performance.
- There are four key metrics.
- Deployment Frequency measures release frequency.
- Lead Time for Changes measures delivery speed.
- Change Failure Rate measures release failures.
- Failed Deployment Recovery Time measures recovery speed.
- Teams should use these metrics to improve their processes, not simply to compare or pressure individual employees.
