---
title: Lecture 1.2 - Setup Part 2, Your github.io Website
layout: lecture
tags:
  - setup
  - github
  - jekyll
description: >-
  Put the Jekyll template on your github.io site, all in the browser.
date: 2026-12-03
---

<br/><br/><br/>
# Setup Part 2: Your github.io Website

notes:
now that we have accounts let's set up our "home on the web"

we'll fill it with interactive plots in Module 3

---

## Your github.io website

[GitHub Pages](https://pages.github.com/) hosts a website for free from a GitHub repository named:

### `<your-username>.github.io`

notes:
the name is very specific!  it has to be exactly your username plus .github.io, all lowercase

---

## The template

We'll start from an [online CV template](CV_TEMPLATE) with interactive plots built in.

<img src="images/jekyll_setup/jekyllWorking2025_line.png" width="65%" style="border: 1px solid black;" alt="The template website: an 'IS445 Jekyll Template' title, Projects/Blog/About links, and a round photo of a corgi with the text 'I am definitely not a corgi!'">

notes:
it has an About page (skills + timeline), a Projects page (where our plots will go) and an optional blog

the screenshot says IS445 -- this is the same template that course uses

---

## 1. Make your copy of the template

[Open the template](CV_TEMPLATE) → **Use this template** → **Create a new repository**

* **Owner:** you
* **Repository name:** **`<your-username>.github.io`**
* **Public**
* **Create repository**

<img src="images/jekyll_setup/usetemplate2.png" width="80%" style="border: 1px solid black;" alt="The online_cv_public_fa2026 repository page on GitHub, marked 'Public template', with the green 'Use this template' button's menu open and its 'Create a new repository' option highlighted with a red box.">

notes:
**demo this live** -- or go straight to the form: CV_TEMPLATE/generate

the name is the one thing to get exactly right: your username + .github.io, all lowercase

leave "Include all branches" unticked

---

## 2. Turn on GitHub Pages

**Settings → Pages** → "Deploy from a branch", `main`, `/ (root)` → **Save**

Then watch the **Actions** tab:

<img src="images/jekyll_setup/actionsBuilding_line.png" width="70%" style="border: 1px solid black;" alt="The GitHub Actions tab with a 'pages build and deployment' workflow run shown with a yellow 'in progress' circle.">

notes:
yellow = building, green = done, red = error (click it to see why)

then go to https://<you>.github.io -- you should see the corgi!

---

## 3. Make it yours

On GitHub, click `_config.yml` → ✏️ and edit "PART 1" at the top:

```yaml
title               : Your Name -- Portfolio
repository          : your-github-username
author:
  name              : Your Name
```

→ **Commit changes** → watch the Actions tab → refresh your site

notes:
this is the edit loop for the whole workshop: edit on GitHub, commit, wait a minute, refresh

more on all the template's files in Module 3 (and in the template's README)

---

notes:

**typically stop here**

---

## Bigger edits: github.dev

On your repository's page, press the **`.`** key → [github.dev](https://github.dev) opens: a full editor (VS Code) in your browser.

Edit several files, then **Source Control** (left bar) → message → **Commit & Push**.

notes:
nice when you're changing more than one file at a time -- github.dev can't build the site, so your live github.io site is your "preview"

---

## Option: a different repository

Already using `<you>.github.io`? Name your copy of the template **anything** (e.g. `webviz_portfolio`):

1. `_config.yml`: `baseurl: "/webviz_portfolio"`
2. Turn on Pages (same as step 2)

Site: `https://<you>.github.io/webviz_portfolio`

notes:
this is also how this workshop's own site works -- baseurl is the repo name

---

## Backup: upload the template by hand

If **Use this template** doesn't work for you:

1. **New repository** → `<your-username>.github.io`, **Public**, tick **"Add a README file"**
2. [⬇️ Download the template zip](CV_TEMPLATE_ZIP) and unzip it
3. **Add file → Upload files** → everything **inside** `online_cv_public_fa2026-main` (not the folder itself), in **two batches** (100 files max each): the `_` folders, then everything else
4. Turn on Pages (step 2)

notes:
most common mistake: uploading the whole folder, so the site lives at github.io/online_cv_public_fa2026-main

---

## Checklist

- [ ] `https://<you>.github.io` shows the template with your name
- [ ] The Colab test notebook ran and drew a plot

Want to preview your site on your own computer instead? That's [Module 6](COURSE_WEBPAGE/module06/) -- optional, and not needed today.

notes:
if both work, we're ready for Modules 2 & 3!

**pause for questions / help**
