#!/usr/bin/env bash
# Publishes this folder to GitHub Pages (macOS / Linux / Git Bash).
#   ./deploy.sh            (repo name defaults to "uusaastaviktoriin")
#   ./deploy.sh my-quiz    (custom repo name)
# Needs git and GitHub CLI (https://cli.github.com), then "gh auth login" once.
set -e
repo="${1:-uusaastaviktoriin}"
command -v git >/dev/null || { echo "Missing git"; exit 1; }
command -v gh  >/dev/null || { echo "Missing GitHub CLI (gh)"; exit 1; }
gh auth status >/dev/null 2>&1 || gh auth login
user="$(gh api user --jq .login)"
[ -d .git ] || git init -b main >/dev/null
git add -A
git -c user.name="$user" -c user.email="$user@users.noreply.github.com" commit -m "Update quiz" >/dev/null 2>&1 || true
if git remote get-url origin >/dev/null 2>&1; then
  git push -u origin main
elif gh repo view "$user/$repo" >/dev/null 2>&1; then
  # The repository already exists: connect to it and replace its contents with this folder.
  git remote add origin "https://github.com/$user/$repo.git"
  git push -u origin main --force
else
  gh repo create "$repo" --public --source . --remote origin --push
fi
# Turn on GitHub Pages (harmless error if it is already on)
gh api -X POST "repos/$user/$repo/pages" -f "source[branch]=main" -f "source[path]=/" >/dev/null 2>&1 || true
echo
echo "Done. The quiz will be live in 1-2 minutes at:"
echo "  https://$user.github.io/$repo/"
