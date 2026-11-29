---
title: Setup Instructions
layout: default
notitle: true
description: >-
  Everything to set up before (or during) the workshop. It all happens in your
  web browser, so there is nothing to install.
---

{% assign cv = site.data.class.urls | where: "id", "cv_template" | first %}
{% assign colab = "https://colab.research.google.com/github/" | append: site.githuburlbase | append: site.baseurl | append: "/blob/" | append: site.branch %}

# Setup Instructions

By the end of the workshop you will have:

1. **A personal website** at `https://<your-username>.github.io` built with [Jekyll](https://jekyllrb.com/), with interactive [Altair](https://altair-viz.github.io/) plots on it (Modules 1-3).
2. **A Streamlit app** at `https://<your-app-name>.streamlit.app` hosted for free on [Streamlit Community Cloud](https://streamlit.io/cloud) (Module 4).

**Everything in the workshop happens in your web browser -- there is nothing to install.** We write Python in [Google Colab](https://colab.research.google.com/) and upload/edit files directly on [github.com](https://github.com/). (Want to install everything on your own computer instead, for after the workshop? See [Module 6]({{site.baseurl}}/module06/). It is optional.)

The slides for [Lecture 1.0]({{site.baseurl}}/module01/lecture01p0.html) and [Lecture 1.2]({{site.baseurl}}/module01/lecture01p2.html) walk through the same steps with screenshots.

**Please try to do Steps 1-3 before the workshop.** We'll do Step 4 together in Module 1, but you're welcome to get a head start.

Contents:
1. [Step 1: Make a GitHub account](#step-1-make-a-github-account)
2. [Step 2: Make sure you can use Google Colab](#step-2-make-sure-you-can-use-google-colab)
3. [Step 3: Run the test notebook](#step-3-run-the-test-notebook)
4. [Step 4: Put the Jekyll template on your github.io site](#step-4-put-the-jekyll-template-on-your-githubio-site)
5. [Coming up in Module 4: a Streamlit account](#coming-up-in-module-4-a-streamlit-account)
6. [Troubleshooting](#troubleshooting)

---

## Step 1: Make a GitHub account

Sign up for a free account at [github.com/signup](https://github.com/signup).

* Your username becomes your website address (`<your-username>.github.io`), so pick something you are happy to put on a CV.
* If you already have a GitHub account *and* already use `<your-username>.github.io` for something else, see [Hosting in a different repository](#option-host-the-template-in-a-different-repository) below.

---

## Step 2: Make sure you can use Google Colab

[Google Colab](https://colab.research.google.com/) runs Jupyter notebooks in your browser, for free, with Altair and pandas already installed. Any Google account works: a personal Gmail account, or your university account. Go to [colab.research.google.com](https://colab.research.google.com/) and sign in.

### Option: use your @illinois.edu account

University of Illinois accounts come with Google services (called "Google Apps @ Illinois"), but you have to **turn them on once** before you can sign in to Google with your `@illinois.edu` address:

1. Go to the **[Illinois Cloud Dashboard](https://cloud-dashboard.illinois.edu/cbdash/)**, choose **Urbana-Champaign**, click **Select**, and log in with your NetID and password.
2. Find the **Google Apps @ Illinois** section and follow the steps to set up (activate) your account. If it asks you to create a password for Google, make one and remember it. It may be different from your NetID password.
3. Give it a few minutes to take effect.
4. Go to [colab.research.google.com](https://colab.research.google.com/), click **Sign in**, and enter `<your-netid>@illinois.edu`. If you're sent to the Illinois login page, log in with your NetID there.

**Already signed in to a personal Google account?** Click your picture (top right) → **Add another account** (or **Switch account**), or use a private/incognito browser window, so Colab and Drive use your Illinois account. Check which account Colab is using by clicking the picture at the top right.

> Some university Google accounts have Colab turned off. If you get an error about access, or the dashboard doesn't show Google for you, a personal Gmail account always works. Illinois users can get help from the [Technology Services Help Desk](https://help.uillinois.edu/).

---

## Step 3: Run the test notebook

1. Open the test notebook directly in Colab: **[open test_install.ipynb in Colab]({{ colab }}/module01/test_install.ipynb)**.
2. Click **Runtime → Run all**. (If Colab warns "This notebook was not authored by Google", click "Run anyway".)
3. The last cells draw an interactive plot and save it to a file called `my_first_chart.json`. Click the **folder icon** in Colab's left sidebar to see the file; right click → **Download** to save it to your computer.

If you see the plot, you're done with Python setup.

### Colab basics: getting files in and out

Colab runs on a temporary computer in the cloud, so files work a little differently than on your own computer:

* **Keep your notebook:** **File → Save a copy in Drive**. Otherwise your changes are lost when you close the tab.
* **Download a file you made** (like `my_first_chart.json`): click the **📁 folder icon** in the left sidebar (click ↻ to refresh if it's empty), hover over the file → **⋮** → **Download**. Files you make **disappear when the session ends**, so download them as you go. (The Module 3 notebook has a cell that zips and downloads all your plot files at once.)
* **Use your own data:** drag a `.csv` file into the 📁 sidebar and read it with `pd.read_csv("your_file.csv")`. You can also read it from a URL or from your Google Drive. Section 8 of the [Module 3 notebook]({{ colab }}/module03/altair_to_json.ipynb) walks through all three options. Uploaded files also disappear when the session ends.

---

## Step 4: Put the Jekyll template on your github.io site

We'll use the **[online CV template]({{ cv.url }})**, a Jekyll site with an About page, a Projects page, and support for interactive vega-lite/Altair plots built in. Its [README]({{ cv.url }}#readme) has more detail on every file.

### 4.1 Make your copy of the template

1. Go to the [template's GitHub page]({{ cv.url }}) and click the green **Use this template** button → **Create a new repository**. (Or go straight to [the "create a new repository" form]({{ cv.url }}/generate).)
2. **Owner:** you. **Repository name:** **exactly** `<your-username>.github.io` (e.g. `jnaiman.github.io`). Any other name won't work as your main site -- watch for typos and capital letters.
3. Make it **Public**, leave "Include all branches" unticked, and click **Create repository**.

You now have your own copy of every template file, at the top level of your repository.

<details><summary><strong>Backup: upload the template by hand</strong> (if "Use this template" doesn't work for you)</summary>
<ol>
<li>On GitHub, click <b>+</b> (top right) → <b>New repository</b>, name it exactly <code>&lt;your-username&gt;.github.io</code>, make it <b>Public</b>, tick <b>"Add a README file"</b>, and click <b>Create repository</b>.</li>
<li><a href="{{ cv.url }}/archive/refs/heads/main.zip">⬇️ Download the template as a zip file</a> and unzip it. You get a folder called <code>online_cv_public_fa2026-main</code>.</li>
<li>On your repository's page click <b>Add file → Upload files</b> and drag in the files and folders from <b>inside</b> that folder (not the folder itself). GitHub only accepts <b>100 files per upload</b>, so do it in <b>two batches</b>: first the folders whose names start with <code>_</code>, <b>Commit changes</b>; then everything else, <b>Commit changes</b> again. (Hidden files like <code>.gitignore</code> may not upload -- that's fine.)</li>
</ol>
</details>

### 4.2 Turn on GitHub Pages and check the build

1. In your repository go to **Settings → Pages**. Under "Build and deployment" set **Source: Deploy from a branch**, **Branch: `main`**, folder **`/ (root)`**, and **Save**.
2. Click the **Actions** tab. A yellow circle means the site is building; it turns green after a minute or two (red means an error -- see [Troubleshooting](#troubleshooting)).
3. Go to `https://<your-username>.github.io`. You should see the template's About page with a corgi. (A 404 page right after a change usually just means "wait another minute".)

### 4.3 Make it yours (a first edit)

On GitHub, click `_config.yml` and then the ✏️ pencil icon. In "PART 1" change:

* `title:` -- e.g. `Your Name -- Portfolio`
* `repository:` -- your GitHub username (e.g. `jnaiman`)
* `author: name:` -- your name

Click **Commit changes**, watch the Actions tab, then refresh your site.

> **Editing several files at once?** On your repository's page press the **`.`** key to open [github.dev](https://github.dev), a full code editor in your browser. Edit as many files as you like, then use **Source Control** (left bar) → type a message → **Commit & Push**.

### Option: host the template in a different repository

Already using your `<your-username>.github.io` for something else, or want to keep this separate? Make your copy of the template with **any** name (say `webviz_portfolio`), then:

1. In `_config.yml` set `baseurl: "/webviz_portfolio"` (a slash plus your repository's name).
2. Turn on Pages as in 4.2.

Your site will be at `https://<your-username>.github.io/webviz_portfolio`.

---

## Coming up in Module 4: a Streamlit account

In Module 4 we'll sign in to [Streamlit Community Cloud](https://share.streamlit.io/) with "Continue with GitHub" and deploy an app. We'll do it together, so there's nothing to do now -- but you're welcome to make the account early.

---

## Troubleshooting

<details><summary><strong>github.io shows a 404 or an old version</strong></summary>
<ul>
<li>Wait 1-2 minutes and refresh -- check the <b>Actions</b> tab for the yellow/green circle.</li>
<li>Check <b>Settings → Pages</b> is set to "Deploy from a branch", <code>main</code>, <code>/ (root)</code>.</li>
<li>Check the repository name is exactly <code>&lt;your-username&gt;.github.io</code>, all lowercase.</li>
<li>Check the files are at the <b>top level</b> of the repository (you should see <code>_config.yml</code> on the repository's front page). If you uploaded by hand, make sure they aren't inside an <code>online_cv_public_fa2026-main</code> folder.</li>
<li>Hard-refresh your browser (<code>Cmd+Shift+R</code> / <code>Ctrl+Shift+R</code>).</li>
</ul>
</details>

<details><summary><strong>The Actions tab shows a red ✗</strong></summary>
<p>Click the failed run, then the failed step, to read the error. The most common cause is a typo in <code>_config.yml</code> or in a project's front matter (the settings between the <code>---</code> lines) -- YAML is picky about spaces after colons and about indentation. Undo your last change and try again.</p>
</details>

<details><summary><strong>Liquid Exception mentioning "repository" or "PAGES_REPO_NWO"</strong></summary>
<p>Open <code>_config.yml</code> and set <code>repository:</code> to your GitHub username (e.g. <code>repository: jnaiman</code>), then commit.</p>
</details>

<details><summary><strong>"Upload files" only takes some of my files</strong></summary>
<p>GitHub accepts at most 100 files per upload. Upload in smaller batches (e.g. one or two folders at a time), clicking <b>Commit changes</b> after each.</p>
</details>

<details><summary><strong>Colab: I can't sign in with my @illinois.edu account</strong></summary>
<p>Make sure you've turned on Google Apps @ Illinois in the <a href="https://cloud-dashboard.illinois.edu/cbdash/">Cloud Dashboard</a> (see <a href="#option-use-your-illinoisedu-account">above</a>) and waited a few minutes. If you're signed in to another Google account, use <b>Add another account</b> or a private/incognito window. If Colab still says you don't have access, use a personal Gmail account for the workshop.</p>
</details>

<details><summary><strong>Colab: the file I made / uploaded is gone</strong></summary>
<p>Colab deletes files when the session ends (after closing the tab or being idle for a while). Re-run the notebook to make them again, and download files as soon as you make them. For data you'll use repeatedly, keep it in Google Drive or at a URL (see section 8 of the Module 3 notebook).</p>
</details>

<details><summary><strong>Colab: clicking "Download" does nothing</strong></summary>
<p>Your browser may be blocking the download. Look for a pop-up or "multiple downloads" icon in the address bar and click <b>Allow</b>. Chrome tends to work best with Colab.</p>
</details>

<details><summary><strong>Colab is down or won't load</strong></summary>
<p>Backup copies of the workshop notebooks are in <a href="{{site.baseurl}}/module06/">Module 6</a>: you can read them in your browser while you wait. For Module 3 you can skip the notebook entirely and use the ready-made JSON files in the <a href="https://github.com/{{site.githuburlbase}}{{site.baseurl}}/tree/{{site.branch}}/module03/jekyll_starter">Jekyll starter folder</a>.</p>
</details>

<details><summary><strong>Colab: "ModuleNotFoundError"</strong></summary>
<p>Add a cell at the top with <code>%pip install &lt;package&gt;</code> and run it first. Altair and pandas are already installed in Colab.</p>
</details>

<details><summary><strong>Colab: my Altair version is older than 6</strong></summary>
<p>The test notebook checks this for you. Run <code>%pip install -U "altair>=6"</code> in a new cell, then <b>Runtime → Restart session</b>, and run the notebook again.</p>
</details>
