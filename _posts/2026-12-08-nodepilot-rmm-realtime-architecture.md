---
title: "Designing NodePilot RMM: Real-Time Machine & Cluster Control"
date: 2026-12-08 09:30:00 +0530
categories: [Projects, DevOps]
tags: [laravel, reverb, websockets, rmm, sanctum]
---

While learning infrastructure automation and remote management workflows, I built **[NodePilot RMM](https://github.com/mvignes2003/nodepilot-rmm)**—a centralized web console to organize machines into clusters, monitor heartbeats, capture remote screenshots, and trigger remote power actions (**Wake**, **Restart**, **Shutdown**).

## High-Level Architecture

The system connects a central Laravel console with lightweight Windows PowerShell agents:

1. **Agent Packaging & Registration:**
   - The backend dynamically packages a PowerShell agent script alongside a `config.json` containing a generated UUID registration key.
   - Once started on a workstation, the agent reads the machine's active MAC and IP address and registers with `/api/agent/register`.
2. **Heartbeat & Command Polling:**
   - Agents send periodic heartbeats (`/api/agent/heartbeat`) and check `/api/agent/commands` for queued actions.
   - Execution output and captured screenshots are posted back to `/api/agent/commands/{id}/result`.
3. **Real-Time Telemetry:**
   - **Laravel Reverb** and **Node.js WebSockets (`ws`)** push live status updates to the dashboard without manual page refreshes.

## Key Security & Access Practices

- **Sanctum API Tokens:** Every agent authenticates API calls against its registered token.
- **Role-Based Permissions:** `spatie/laravel-permission` gates sensitive actions like `machine_control`, `cluster_control`, and `download agent`.

Check out the source repository on GitHub: [mvignes2003/nodepilot-rmm](https://github.com/mvignes2003/nodepilot-rmm).
