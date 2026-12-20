#!/bin/bash
# Linux/macOS equivalent of forpy-landing/deploy-to-github.bat
# Deploys forpy-landing to GitHub Pages.

set -e

# Git operations
git add -A

# nothing staged? then exit
if git diff --cached --quiet 2>/dev/null; then
    echo "No changes to deploy."
    exit 0
fi

# commit with timestamp
STAMP=$(date +"%Y-%m-%d_%H-%M")
git commit -m "deploy $STAMP"

# push current branch
git push -u origin HEAD

echo "Push OK. GitHub Pages will update the site in about a minute."
echo "Opening https://vanikbag.github.io/forpy-landing/"
