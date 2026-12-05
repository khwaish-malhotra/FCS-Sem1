#!/bin/bash
# Practical 4 - Basic and user status commands

# i. User identity & session management
whoami
id
id -u; id -g; id -G; id -un
who
who -H
who -b
tty

# ii. Privilege escalation
# su - <username>        # switch user (asks for that user's password - run manually)
sudo -l                  # list sudo privileges
sudo -v                  # refresh sudo timestamp
sudo -k                  # invalidate cached credentials
# sudo -i                # root login shell (interactive)

# iii. System telemetry & environment
uname -a
uname -s; uname -r; uname -m
uptime
uptime -p
uptime -s
free
free -h
free -m
hostname
hostname -i
hostname -f
date
date -u
date +"%Y-%m-%d %H:%M:%S"
cal
cal -3
cal -y
cal -j

# iv. Help & navigation aids
man -f ls                # short summary (same as whatis)
man -k "directory" | head
help cd
help -d echo
history 10

# v. Terminal control & power management
clear
clear -x
# reboot                 # restarts the machine - run manually only when required
# reboot -f
# reboot -p
