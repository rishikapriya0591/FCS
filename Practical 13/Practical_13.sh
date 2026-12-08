#!/bin/bash
# Practical 13 - command reference. Run the commands one at a time.

top
# press q to exit
sudo apt update
sudo apt install htop sysstat
htop
# press F10 to exit
vmstat
vmstat 2 5
iostat
iostat 2 5
free -h
