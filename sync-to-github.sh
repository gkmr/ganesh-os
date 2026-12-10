#!/usr/bin/env bash
# Sync the Drive-exported fleet bundle into the ganesh-os git repo and push.
# Usage: bash sync-to-github.sh            (uses defaults below)
#        REPO_DIR=~/code/ganesh-os bash sync-to-github.sh
# Never touches: README.md CHANGELOG.md .gitignore CLAUDE.md (repo-owned files).
# Nothing is committed unless this clone has the privacy gate hooks (see below).
set -euo pipefail
REPO_DIR="${REPO_DIR:-$HOME/Documents/Claude/ganesh-os}"      # where the repo lives (or will be created)
REMOTE="${REMOTE:-}"                                          # e.g. git@github.com:gkmr/ganesh-os.git ; leave empty to auto-create with gh
GH_USER="${GH_USER:-gkmr}"                                    # the GitHub account that owns the repo; the push uses this account's gh login
PRIVATE_DIR="${PRIVATE_DIR:-$HOME/Documents/Claude/ganesh-os-private}"   # privacy gate files, kept outside the repo
BUNDLE="$(cd "$(dirname "$0")" && pwd)"

echo "bundle: $BUNDLE"
echo "repo:   $REPO_DIR"
mkdir -p "$REPO_DIR"; cd "$REPO_DIR"

if [ ! -d .git ]; then
  git init -b main
  if [ -n "$REMOTE" ]; then git remote add origin "$REMOTE";
  elif command -v gh >/dev/null 2>&1; then gh repo create ganesh-os --private --source=. --remote=origin >/dev/null && echo "created private repo ganesh-os on GitHub";
  else echo "no remote: install gh (brew install gh; gh auth login) or rerun with REMOTE=git@github.com:<you>/ganesh-os.git"; fi
else
  git pull --rebase --autostash origin main 2>/dev/null || true
fi

# privacy gate, fail closed: the commit and push hooks rewrite private wording and refuse what is left.
# A clone without them (a fresh clone, a new machine) publishes nothing until they are installed.
for h in pre-commit pre-push; do
  if ! grep -q "privacy_hook" ".git/hooks/$h" 2>/dev/null; then
    echo "STOP: the privacy gate hook $h is missing in this clone. Not committing."; exit 1; fi
done
# paths on the gate's deny list never reach the index, even when the bundle carries them
if [ -f "$PRIVATE_DIR/deny-paths.txt" ]; then
  grep -v '^#' "$PRIVATE_DIR/deny-paths.txt" | sed '/^$/d' | while IFS= read -r g; do
    grep -qxF "$g" .git/info/exclude 2>/dev/null || echo "$g" >> .git/info/exclude
  done
fi

# copy the bundle in; repo-owned root files are never overwritten; nothing is deleted from the repo
rsync -a --exclude 'sync-to-github.sh' --exclude 'README.md' --exclude 'CHANGELOG.md' --exclude '.gitignore' --exclude 'CLAUDE.md' "$BUNDLE"/ "$REPO_DIR"/

# safety: refuse to commit if a bot token or a relay secret slipped in
if grep -rEq "[0-9]{9,10}:AA[A-Za-z0-9_-]{30,}|\"secret\": *\"[0-9a-f]{40,}" --exclude-dir=.git . ; then
  echo "STOP: a bot token or relay secret is present in the tree. Not committing."; exit 1; fi

git add -A
# let the gate rewrite the staged files first, so a tree that only differs by private wording counts as unchanged
/usr/bin/python3 "$PRIVATE_DIR/privacy_hook.py" pre-commit || { echo "STOP: the privacy gate refused the staged files. Not committing."; exit 1; }
if git diff --cached --quiet; then echo "nothing new to commit"; else
  git commit -m "fleet sync $(date -u +%Y-%m-%dT%H:%MZ)" >/dev/null
  echo "committed"; fi

# push as the repo owner without switching the active gh account (another account may be the active one)
if command -v gh >/dev/null 2>&1 && gh auth token --user "$GH_USER" >/dev/null 2>&1; then
  git -c credential.helper= -c credential.helper="!f() { echo username=$GH_USER; echo password=\$(gh auth token --user $GH_USER); }; f" push -u origin main
else
  git push -u origin main
fi
echo "pushed: $(git remote get-url origin | sed -E 's#//[^@/]+@#//#')"
