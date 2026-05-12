#!/usr/bin/env bash
set -euo pipefail

# Run this script from the repository root after creating an empty GitHub repo.
# Usage:
#   bash scripts/upload_template.sh YOUR-USERNAME authority-to-visibility-amplification

GITHUB_USER="${1:-YOUR-USERNAME}"
REPO_NAME="${2:-authority-to-visibility-amplification}"

if [ "$GITHUB_USER" = "YOUR-USERNAME" ]; then
  echo "Replace YOUR-USERNAME with your GitHub username."
  exit 1
fi

git init
git add .
git status
git commit -m "Add final BANA 698 project repository"
git branch -M main
git remote add origin "https://github.com/${GITHUB_USER}/${REPO_NAME}.git"
git push -u origin main
