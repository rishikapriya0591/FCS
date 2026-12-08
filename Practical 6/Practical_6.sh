#!/bin/bash
# Practical 6 - command reference. Run the commands one at a time.

free -h
vmstat 1 3
# While Practical_6_paging is waiting, in another terminal:
# pmap <PID>
# cat /proc/<PID>/maps
