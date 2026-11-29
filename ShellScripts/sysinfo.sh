#!/bin/bash
# Author: Rishu Rana
# Roll Number: 26016600010
# Script: sysinfo.sh - System Information Report

echo "=========================================="
echo "System Information Report"
echo "=========================================="
echo "Name: Rishu Rana"
echo "Roll Number: 26016600010"
echo "Date: $(date)"
echo "=========================================="
echo ""
echo "--- CPU Information ---"
echo "CPU Model: $(lscpu | grep "Model name" | cut -d: -f2 | xargs)"
echo "Number of Cores: $(lscpu | grep "^CPU(s):" | awk '{print $2}')"
echo ""
echo "--- Memory Information ---"
free -h | awk 'NR==1 || NR==2 {print "Total Memory: " $2 " | Used Memory: " $3 " | Free Memory: " $4}'
echo ""
echo "--- Top 3 Processes by CPU Usage ---"
ps aux --sort=-%cpu | head -4
echo ""
echo "=========================================="
echo "Report generated successfully."
echo "=========================================="
