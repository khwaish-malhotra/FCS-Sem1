#!/bin/bash
# Practical 6 - Linux memory management
# 1. Baseline memory inspection
free -h
vmstat 1 3

# 2. Heap expansion with sbrk()
gcc Practical_6.c -o sbrk_demo && ./sbrk_demo

# 3. malloc thresholds - trace system calls with strace
gcc Practical_6_malloc.c -o malloc_demo && ./malloc_demo
strace -e trace=brk,mmap,munmap ./malloc_demo

# 4. Virtual (VIRT) vs resident (RSS) memory
gcc Practical_6_mem.c -o mem_demo
# Run ./mem_demo, press Ctrl+Z at each "Press ENTER" prompt, then in the same terminal:
#   pmap -x <PID> | tail -n 1        # total Kbytes (virtual) and RSS
#   grep -E 'VmSize|VmRSS' /proc/<PID>/status
#   cat /proc/<PID>/maps
# and resume with 'fg'.
