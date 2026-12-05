#!/bin/bash
# Practical 13 - System performance analysis (top, htop, vmstat, iostat, free)

top                                  # CPU, memory, processes - press 'q' to exit

sudo apt update
sudo apt install htop -y             # only if htop is not installed
htop                                 # press F10 to exit

vmstat                               # one-time report
vmstat 2                             # every 2 seconds - press Ctrl+C to stop

sudo apt install sysstat -y          # only if iostat is not installed
iostat
iostat 2                             # every 2 seconds - press Ctrl+C to stop

free -h                              # memory and swap in human-readable form
