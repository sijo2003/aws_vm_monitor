#!/bin/bash
set -x
##########################
#Author:sijojohnanchal2003@gmail.com
#Date:4-12-2026
#########################
#This is a script to monitor aws services
#services
#CPU usage
#memory usage
#disk usage
########################

echo "========== EC2 SYSTEM MONITORING =========="

# 1. Running Services
echo ""
echo "----- RUNNING SERVICES -----"
systemctl list-units --type=service --state=running --no-pager

# 2. CPU Usage
echo ""
echo "----- CPU USAGE -----"
top -bn1 | grep "Cpu(s)"

# 3. Memory Usage
echo ""
echo "----- MEMORY USAGE -----"
free -h

# 4. Disk Usage
echo ""
echo "----- DISK USAGE -----"
df -h

echo ""
echo "========== MONITORING COMPLETED =========="

