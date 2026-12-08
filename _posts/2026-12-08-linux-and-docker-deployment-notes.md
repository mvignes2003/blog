---
title: "Linux & Docker Deployment Checklist for PHP & Laravel Apps"
date: 2026-12-08 10:00:00 +0530
categories: [DevOps, Linux]
tags: [linux, docker, deployment, mysql, postgresql]
---

Moving a PHP/Laravel application from local development to a live Linux server requires consistent environment checks and database hygiene. Here is a practical checklist I follow during deployments and containerization practice.

## 1. Environment & Permissions

Always keep environment-specific secrets in `.env` (never committed to Git) and confirm web server permissions on Laravel's writable paths:

```bash
chmod -R 775 storage bootstrap/cache
php artisan config:cache
php artisan route:cache
php artisan view:cache
```

## 2. Database Readiness (MySQL & PostgreSQL)

- Verify database connectivity and run migrations carefully (`php artisan migrate --force` in production).
- Keep regular logical backups before schema changes:

```bash
# MySQL backup example
mysqldump -u db_user -p database_name > backup.sql

# PostgreSQL backup example
pg_dump -U db_user database_name > backup.sql
```

## 3. Containerizing Frontend & Backend Builds

Using **Docker** keeps local and production runtimes identical. For static frontend builds (like Vite + React), a clean multi-stage `Dockerfile` builds assets in a Node image and serves only the compiled `dist/` files via `nginx:alpine`—keeping the final production image small and fast.
