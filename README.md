# Vignesh's Tech Notes

Personal technical blog built with **Jekyll** and **[jekyll-theme-chirpy](https://github.com/cotes2020/jekyll-theme-chirpy)**, automatically deployed to GitHub Pages via GitHub Actions.

## Adding a New Post

Create a Markdown file inside `_posts/` using the naming convention `YYYY-MM-DD-title.md`:

```markdown
---
title: "Your Post Title"
date: 2026-12-08 10:00:00 +0530
categories: [Category, Subcategory]
tags: [tag1, tag2]
---
```

Push to `main` and `.github/workflows/deploy-jekyll.yml` will build and publish the update automatically.
