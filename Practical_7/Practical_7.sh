#!/bin/bash
# Practical 7 - Version control & fundamental Git operations

# Installing Git (Ubuntu/Debian)
sudo apt update
sudo apt install git -y
git --version

# One-time configuration
git config --global user.name "Khwaish Malhotra"
git config --global user.email "your.email@example.com"
git config --global init.defaultBranch main
git config --list

# Step 1: Repository initialization
mkdir ~/git_demo
cd ~/git_demo
git init

# Step 2: Untracked files
echo "# Git Fundamentals Demo" > README.md
echo "console.log('Hello Git');" > app.js
git status

# Step 3: Staging
git add README.md
git add .
git status

# Step 4: Committing
git commit -m "Initial commit: Add README.md and app.js"
git status

# Step 5: Modify & review differences
echo "This lab covers basic Git operations." >> README.md
git diff
git add README.md
git commit -m "docs: Update README with lab summary"

# Step 6: Viewing commit history
git log
git log --oneline
git log --stat
git log --graph --oneline
