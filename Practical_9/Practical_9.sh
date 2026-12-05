#!/bin/bash
# Practical 9 - GitHub repository & syncing local/remote repositories
# Replace YOUR_USERNAME with your GitHub username.
# (Step 1 is done on github.com: + -> New repository -> name: github-sync-demo, keep it empty.)

# Step 2: Create and link local repository
mkdir ~/github-sync-demo
cd ~/github-sync-demo
git init
echo "# GitHub Synchronization Lab" > README.md
echo "console.log('Sync complete!');" > index.js
git add .
git commit -m "feat: Initial project setup"
git branch -M main
git remote add origin https://github.com/YOUR_USERNAME/github-sync-demo.git
git remote -v

# Step 3: Push to GitHub (use your Personal Access Token as the password)
git push -u origin main

# Step 4: Clone the remote repository
cd ~
git clone https://github.com/YOUR_USERNAME/github-sync-demo.git cloned_project
cd ~/cloned_project
git log --oneline

# Step 5: Change in cloned copy and push
echo "New line added from secondary environment." >> README.md
git add README.md
git commit -m "docs: Update README from secondary workspace"
git push

# Step 6: Pull updates into the primary workspace
cd ~/github-sync-demo
git fetch origin
git pull origin main
cat README.md
git log --oneline
