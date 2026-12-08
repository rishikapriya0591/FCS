#!/bin/bash
# Practical 1 - command reference. Run the commands one at a time.

sudo apt update
sudo apt install build-essential
gcc --version

# Time stamping
mkdir A1
cd A1
touch a1.txt
echo "Hello world" > a1.txt
stat a1.txt
touch -a -t 200001181025.16 a1.txt
stat a1.txt
touch -m -t 200001181025.16 a1.txt
stat a1.txt
rm a1.txt
cd ..
rmdir A1
