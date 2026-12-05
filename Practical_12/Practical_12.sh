#!/bin/bash
# Practical 12 - Virtualization: creating and using a virtual machine
# Part A (VirtualBox GUI): New -> Name: Ubuntu-Lab, Type: Linux, Version: Ubuntu (64-bit)
#   RAM: 2048 MB | Hard disk: VDI, dynamically allocated, 20 GB | Start -> select Ubuntu ISO -> install.
# Part B: run the commands below in the Ubuntu terminal inside the VM.

pwd
ls
mkdir lab
cd lab
echo "Virtualization Lab" > test.txt
cat test.txt                         # -> Virtualization Lab
uname -a
free -h
