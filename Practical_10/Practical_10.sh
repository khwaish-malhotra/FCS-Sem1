#!/bin/bash
# Practical 10 - Cloud service models (IaaS, PaaS, SaaS)
#
# Part A (IaaS): Google Cloud Console -> Compute Engine -> VM Instances -> Create Instance
#                Name: cloud-lab, OS: Ubuntu Linux, small/basic machine -> Create -> click SSH.
#                Then run the commands below in the SSH terminal.
# Part B (PaaS): Google App Engine  - https://cloud.google.com/appengine  (observation only)
# Part C (SaaS): Google Docs        - https://docs.google.com/  (create, type, save & share a document)

pwd
ls
mkdir cloudlab
cd cloudlab
echo "Hello Cloud" > test.txt
cat test.txt
