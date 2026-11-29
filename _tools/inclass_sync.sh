#!/bin/bash
# =============================================================================
#  Live "in class" sync for Modules 3 & 4 (instructor only).
#
#  Every 15 seconds: copy the files you are live-editing into an inclass/
#  folder of this repo, then commit + push ONLY that folder, so participants
#  can follow along on GitHub (refresh the folder's page to see the latest).
#
#  Usage (from anywhere; stop with CTRL+C):
#
#    # Module 3: a local copy of the online CV template you demo with
#    bash _tools/inclass_sync.sh jekyll    ~/webviz_demo_site
#
#    # Module 4: the folder with your demo streamlit_app.py + requirements.txt
#    bash _tools/inclass_sync.sh streamlit ~/webviz_demo_app
#
#    # Files you edit directly inside module03/inclass or module04/inclass
#    # (e.g. a notebook saved there from jupyter lab) -- just commit + push:
#    bash _tools/inclass_sync.sh push module03/inclass
#
#  Options (environment variables):
#    INTERVAL=30 bash _tools/inclass_sync.sh ...   # seconds between pushes (default 15)
#    DEST=module04/inclass_day2 bash ...           # a different destination folder
#
#  Only the destination folder is ever committed, so other uncommitted work in
#  this repo is left alone.  Each push also triggers a (fast) GitHub Pages
#  rebuild; the inclass folders are excluded from the site in _config.yml, so
#  they're only viewed on GitHub.
#
#  Based on githubAutoSyncJekyll / githubAutoSyncStreamlit + auto_commit.sh
#  from the IS445 course repo.
# =============================================================================

set -u

MODE="${1:-}"
SRC="${2:-}"
INTERVAL="${INTERVAL:-15}"
REPO="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"

usage() { sed -n '9,20p' "${BASH_SOURCE[0]}"; exit 1; }

case "$MODE" in
  jekyll)    DEST="${DEST:-module03/inclass}"; [ -d "$SRC" ] || usage ;;
  streamlit) DEST="${DEST:-module04/inclass}"; [ -d "$SRC" ] || usage ;;
  push)      DEST="${DEST:-$SRC}";             [ -n "$DEST" ] || usage ;;
  *) usage ;;
esac

[ "$MODE" != "push" ] && SRC="$(cd "$SRC" && pwd)"
cd "$REPO" || exit 1
mkdir -p "$DEST"

# Don't copy build output, caches or OS clutter.
EXCLUDES=(--exclude '.DS_Store' --exclude '.ipynb_checkpoints' --exclude '__pycache__'
          --exclude '_site' --exclude '.jekyll-cache' --exclude '.git' --exclude '.streamlit/secrets.toml')

copy_files() {
  case "$MODE" in
    jekyll)
      # Just the parts of the online CV template participants edit
      # (the _template/ machinery, Gemfile, etc. are left out).
      for item in _config.yml _posts about_me my_assets projects python_notebooks; do
        [ -e "$SRC/$item" ] && rsync -a "${EXCLUDES[@]}" "$SRC/$item" "$DEST/"
      done ;;
    streamlit)
      # Everything in the app folder (app_pages/, data files, ...).
      rsync -a "${EXCLUDES[@]}" "$SRC/" "$DEST/" ;;
    push) : ;;
  esac
}

echo "Syncing ${SRC:-$DEST} -> $REPO/$DEST every ${INTERVAL}s.  CTRL+C to stop."
while true; do
  copy_files
  git add -A -- "$DEST"
  if ! git diff --cached --quiet -- "$DEST"; then
    git commit -q -m "In class update: $(date '+%Y-%m-%d %H:%M:%S')" -- "$DEST" \
      && { git push -q && echo "$(date '+%H:%M:%S') pushed" || echo "$(date '+%H:%M:%S') push FAILED (will retry)"; }
  fi
  sleep "$INTERVAL"
done
