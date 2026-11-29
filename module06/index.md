---
layout: week
icon: undraw_software-engineer_xv60.svg
visible: true
notitle: true
examples:
  - filename: installation_instructions.html
    type: link
    title: Installing Everything Locally
    description: Step-by-step installs (Miniconda, git, Ruby & Jekyll), working on your site and app locally, and troubleshooting.
  - filename: environment.yml
    type: githubraw
    title: Conda environment file (environment.yml)
    description: "Create the workshop environment with: conda env create -f environment.yml"
    link: module06/env_files/environment.yml
  - filename: requirements.txt
    type: githubraw
    title: pip requirements file (requirements.txt)
    description: For people who prefer pip over conda.
    link: module06/env_files/requirements.txt
  - filename: test_install.ipynb
    type: ipynb
    title: "Backup: Module 1 test-your-setup notebook (view on this site)"
    description: Read the notebook in your browser if Google Colab is down. The "download" link saves it to open with jupyter lab.
    link: module01/test_install.ipynb
  - filename: altair_to_json.ipynb
    type: ipynb
    title: "Backup: Module 3 notebook, Altair plots to JSON (view on this site)"
    description: Read the notebook in your browser if Google Colab is down. Run it locally with jupyter lab, and the JSON files are saved next to it.
    link: module03/altair_to_json.ipynb
---

# Installing Everything Locally (Optional)

**The installs in this module are optional, for after the workshop.** Everything in Modules 1-5 works in your web browser. Here we install the same tools on your own computer, so you can preview your website and Streamlit app locally and only push changes online when you're happy with them:

* **Python** with Altair, pandas, JupyterLab and Streamlit (via Miniconda) -- instead of Google Colab,
* **git** -- instead of uploading files on github.com, and
* **Ruby & Jekyll** -- to preview your github.io site with `bundle exec jekyll serve`.

**Backup copies of the workshop notebooks** are also here (see Resource Links below), in case Google Colab is down: you can read each notebook in your browser and copy its code, or download it and run it with `jupyter lab` once Python is installed. If Colab is down during the workshop, the ready-made JSON files in the [Jekyll starter folder](https://github.com/{{site.githuburlbase}}{{site.baseurl}}/tree/{{site.branch}}/module03/jekyll_starter) let you keep going with Lecture 3.2 without running any code.

[Lecture 6.1](lecture6p1.html) covers installing; [Lecture 6.2](lecture6p2.html) covers working on the site and app you already made. The [Installing Everything Locally](installation_instructions.html) page has every step plus troubleshooting.

### Optional Materials and Resources
1. [Jekyll installation guides](https://jekyllrb.com/docs/installation/) and the [Jekyll step-by-step tutorial](https://jekyllrb.com/docs/step-by-step/01-setup/)
2. [GitHub's guide to git](https://docs.github.com/en/get-started/getting-started-with-git) and the [git cheat sheet](https://education.github.com/git-cheat-sheet-education.pdf)
3. [Conda: managing environments](https://docs.conda.io/projects/conda/en/latest/user-guide/tasks/manage-environments.html)
4. [Streamlit: install and run locally](https://docs.streamlit.io/get-started/installation)
5. [VS Code](https://code.visualstudio.com/docs) docs
