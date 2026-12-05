#!/bin/bash
# Practical 8 - Basic Linux command-line operations

# Step 1: Environment navigation & inspection
pwd
ls
ls -l
ls -la
cd /tmp
pwd
cd ~

# Step 2: Directory & file creation
mkdir -p ~/cli_lab/notes ~/cli_lab/data
cd ~/cli_lab
touch notes/day1.txt notes/day2.txt data/dataset1.csv
ls -R

# Step 3: Copy, move, rename
echo "Linux CLI Fundamentals - Day 1 Notes" > notes/day1.txt
echo "Linux CLI Fundamentals - Day 2 Notes" > notes/day2.txt
cp notes/day1.txt notes/day1_backup.txt
mv notes/day1_backup.txt data/
mv notes/day2.txt notes/day2_archived.txt
ls -l notes data

# Step 4: Viewing file contents
cat notes/day1.txt
cat -n notes/day1.txt notes/day2_archived.txt
# less /etc/services          # interactive pager - press 'q' to exit (run manually)
head -n 5 /etc/passwd
tail -n 5 /etc/passwd

# Step 5: Help & documentation
whatis cp
whatis ls
cp --help | head -n 20
# man mkdir                   # interactive - press 'q' to exit (run manually)
man -k "directory" | head

# Step 6: Safe cleanup (interactive confirmation; 'yes' answers the prompts here)
cd ~
yes | rm -i ~/cli_lab/data/day1_backup.txt ~/cli_lab/data/dataset1.csv
rmdir ~/cli_lab/data
yes | rm -r -i ~/cli_lab
