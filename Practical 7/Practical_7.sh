#!/bin/bash
# Practical 7 - command reference. Run the commands one at a time.

git config --global user.name "Your Name"
git config --global user.email "your.email@example.com"
git config --global init.defaultBranch main
mkdir ~/git_demo
cd ~/git_demo
git init
echo "# Git Fundamentals Demo" > README.md
echo "console.log('Hello Git');" > app.js
git status
git add .
git commit -m "Initial commit: Add README.md and app.js"
echo "This lab covers basic Git operations." >> README.md
git diff
git add README.md
git commit -m "docs: Update README with lab summary"
git log
git log --oneline
git log --stat
