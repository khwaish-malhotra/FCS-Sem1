#!/bin/bash
# Practical 5 - compile and run the three process programs
gcc -Wall Practical_5.c      -o fork_demo && ./fork_demo
gcc -Wall Practical_5_exec.c -o exec_demo && ./exec_demo
gcc -Wall Practical_5_wait.c -o wait_demo && ./wait_demo
# Process hierarchy (run while wait_demo is sleeping, e.g. in a second terminal):
# ps -ef --forest | grep wait_demo
# pstree -p
