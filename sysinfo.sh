#!/bin/bash
# Author: <your name>
# Description: Prints a formatted system information report

STUDENT_NAME="________________"
ROLL_NO="__________"

echo "=========================================================="
echo " Name: $STUDENT_NAME | Roll No: $ROLL_NO | Date: $(date '+%d-%m-%Y %H:%M:%S')"
echo "=========================================================="
echo
echo "--- CPU ---"
echo "Model : $(lscpu | awk -F: '/Model name/ {gsub(/^[ \t]+/,"",$2); print $2}')"
echo "Cores : $(lscpu | awk -F: '/^CPU\(s\):/ {gsub(/^[ \t]+/,"",$2); print $2}')"
echo
echo "--- Memory ---"
free -h | awk '/^Mem:/ {print "Total : " $2; print "Used  : " $3}'
echo
echo "--- Top 3 Processes by CPU ---"
ps aux | sort -nrk 3 | head -3 | awk '{printf "%-8s PID %-7s CPU %-5s %s\n", $1, $2, $3"%", $11}'
echo
echo "=========================================================="
echo " Report generated successfully."
echo "=========================================================="
