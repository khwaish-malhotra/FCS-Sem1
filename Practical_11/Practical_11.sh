#!/bin/bash
# Practical 11 - Cloud-based virtual machine
# Create the VM first: Google Cloud Console -> Compute Engine -> VM Instances -> Create Instance
#   VM Name: cloud-lab-vm | OS: Ubuntu Linux | Machine: small/basic | Boot disk: Ubuntu | Network: Default
# Click SSH, then run the commands below in the browser terminal.

pwd                                  # 1. current directory
ls                                   # 2. list files
mkdir cloudlab                       # 3. create directory
cd cloudlab                          # 4. enter directory
echo "Cloud Computing Lab" > test.txt  # 5. create file
cat test.txt                         # 6. display file  -> Cloud Computing Lab
whoami                               # 7. current user
free -h                              # 8. memory
df -h                                # 9. disk space
uname -a                             # 10. Linux version
