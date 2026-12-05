#!/bin/bash
# Practical 3 - Directory-oriented commands: cd, pwd, mkdir, rmdir and their options

mkdir -p ~/dir_lab/real/html
cd ~/dir_lab
ln -s real/html link_dir          # symbolic link used to show pwd -L vs pwd -P

# pwd
pwd
cd link_dir
pwd -L                            # logical path (includes the symlink)
pwd -P                            # physical path (symlinks resolved)

# cd
cd ~                              # home directory
cd /                              # root directory
cd -                              # previous directory
cd ..                             # parent directory
cd -P ~/dir_lab/link_dir; pwd

# mkdir
cd ~/dir_lab
mkdir -v demo1                    # verbose
mkdir -pm 755 app/build/logs/2026 # nested directories with permissions 755
ls -ld app/build/logs/2026

# rmdir
mkdir -p grandparent/parent/nested
rmdir -pv grandparent/parent/nested   # removes nested, parent, grandparent (all empty)
rmdir demo1
rmdir app 2>&1 || echo "rmdir refuses to delete a non-empty directory"

# cleanup
cd ~
rm -rf ~/dir_lab
