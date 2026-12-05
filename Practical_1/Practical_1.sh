#!/bin/bash
# Practical 1 - (a) Linux on VirtualBox, (b) GCC compiler, (c) Time stamping & makefile
# Run these commands one by one in the Linux terminal.

# ---------- (a) Installation: done through the VirtualBox GUI (see Practical_1_Aim.txt) ----------

# ---------- (b) Introduction to GCC compiler ----------
gcc --version                      # check if GCC is installed
# sudo apt update                  # (only if GCC is missing)
# sudo apt install build-essential
gcc -v                             # detailed build information

gcc -E Practical_1.c -o hello.i    # 1. Preprocessing
gcc -S hello.i       -o hello.s    # 2. Compilation  (assembly)
gcc -c hello.s       -o hello.o    # 3. Assembly     (object file)
gcc hello.o          -o hello      # 4. Linking      (executable)
./hello; echo " <- exit code: $?"
gcc -Wall Practical_1.c -o hello   # shows warning: return type of 'main' is not 'int'
gcc Practical_1.c                  # default output file a.out
./a.out

# ---------- (c) Time stamping ----------
echo "sample" > File2.txt
stat File2.txt
touch -a -t 200010192015.16 File2.txt   # set access time
touch -m -t 202210181920.10 File2.txt   # set modification time
ls -l  File2.txt                        # modification time
ls -lu File2.txt                        # access time
ls -lc File2.txt                        # change time

# ---------- (c) Automating execution using makefile ----------
make              # builds test.exe from main.c add.c sub.c mul.c calc.h
./test.exe
make clean        # removes *.o and *.exe
