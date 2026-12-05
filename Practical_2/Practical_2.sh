#!/bin/bash
# Practical 2 - Basic Linux commands: navigation, file manipulation, viewing, whereis, whatis

# Step 1: Directory creation & navigation setup
pwd
mkdir -p ~/linux_lab/docs
cd ~/linux_lab

# Step 2: File creation & manipulation
echo "Line 1: Linux system administration" > sample.txt
echo "Line 2: Command line interface basics" >> sample.txt
cp -v sample.txt docs/sample_backup.txt
mv -v sample.txt primary.txt

# Step 3: Viewing file contents
cat -n primary.txt
# less /etc/passwd            # interactive pager - press 'q' to exit (run manually)

# Step 4: Binary & documentation inquiry
whereis ls
whatis cat
whatis less

# Options reference examples
ls -lah /var/log | head
whereis -b gcc
whatis cp mv rm

# Step 5: Safe directory cleanup (interactive confirmation; 'yes' answers the prompts here)
cd ~
yes | rm -r -i ~/linux_lab
