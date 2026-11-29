# Build scripts (not part of the website)

Jekyll ignores folders that start with `_` unless told otherwise, so nothing here is published.

## Notebooks

The workshop notebooks are generated, so edit the script and not the `.ipynb`:

```bash
conda activate webviz
python _tools/make_test_install_nb.py      # -> module01/test_install.ipynb
python _tools/make_altair_to_json_nb.py    # -> module03/altair_to_json.ipynb
```

The notebooks are committed **without outputs** (so they open cleanly in Colab).

## Refreshing the ready-made JSON files

The `.json` files in `module03/jekyll_starter/my_assets/json/`, `module03/any_site_starter/` and `module04/streamlit_starter/` are the output of `module03/altair_to_json.ipynb`. After changing that notebook, run it **outside the repo** and copy the results back:

```bash
mkdir -p /tmp/nb && cp module03/altair_to_json.ipynb /tmp/nb/ && cd /tmp/nb
jupyter nbconvert --to notebook --execute altair_to_json.ipynb --output executed.ipynb
cd -
cp /tmp/nb/my_json_files/{bars_by_state,corgis_over_time,mobility_dashboard,mobility_scatter}.json module03/jekyll_starter/my_assets/json/
cp /tmp/nb/my_json_files/{mobility_scatter,corgis_over_time}.json module03/any_site_starter/
cp /tmp/nb/my_json_files/mobility_scatter.html module03/any_site_starter/standalone_from_altair.html
cp /tmp/nb/my_json_files/corgis_over_time.json module04/streamlit_starter/
```

Use **Altair 6.x** (the JSONs declare a vega-lite v6 schema). The online CV template bundles an older vega-lite 5 library; it draws these v6 files fine (tested), but logs a version warning in the browser console.

The project-card image `module03/jekyll_starter/my_assets/pngs/altair_workshop_card.png` was rendered from `mobility_scatter.json` with [vl-convert](https://github.com/vega/vl-convert) (`pip install vl-convert-python`):

```python
import json, vl_convert as vlc
spec = json.load(open("mobility_scatter.json")); spec["width"] = 560; spec["height"] = 330
open("altair_workshop_card.png", "wb").write(vlc.vegalite_to_png(json.dumps(spec), vl_version="6.4", scale=1.5))
```

## Live in-class folders (Modules 3 & 4)

`module03/inclass/` and `module04/inclass/` are "follow along live" folders. During a demo, run `_tools/inclass_sync.sh` in a spare Terminal. Every 15 seconds it copies the files you're editing into the folder, then commits and pushes **only that folder**, so participants can refresh it on GitHub. It's based on IS445's `auto_commit.sh` / `githubAutoSync*` functions.

```bash
# Module 3: your local copy of the online CV template (copies _config.yml, _posts,
# about_me, my_assets, projects, python_notebooks -- the parts participants edit)
bash _tools/inclass_sync.sh jekyll    ~/webviz_demo_site

# Module 4: your demo app folder (copies everything in it)
bash _tools/inclass_sync.sh streamlit ~/webviz_demo_app

# Files you edit directly inside an inclass folder (e.g. a notebook saved there)
bash _tools/inclass_sync.sh push module03/inclass
```

Stop it with `CTRL+C`. Use `INTERVAL=30` to slow it down or `DEST=module04/inclass_day2` to use another folder. Because only the destination folder is committed, other uncommitted work in the repo is left alone. Both folders are excluded from the site build (`_config.yml`), so they're only viewed on GitHub. That also means the Jekyll files in them, which contain their own Liquid, can't break the workshop site. Each push still triggers a quick GitHub Pages rebuild.

**Before the workshop:** the two `README.md` files are the only content. If you'd rather start each workshop clean, delete last time's demo files (but keep the READMEs) and commit.
