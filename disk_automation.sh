#!/bin/bash

# Variables
LOG_DIR="$HOME/project_logs"
REPORT="$HOME/disk_report.txt"
DATE=$(date)

# Create log directory if not exists
mkdir -p $LOG_DIR

# Write report header
echo "===== Disk Report =====" > $REPORT
echo "Date: $DATE" >> $REPORT

# Disk usage info
echo "Disk Usage:" >> $REPORT
df -h >> $REPORT

# Delete logs older than 3 days
find $LOG_DIR -name "*.log" -mtime +3 -delete

echo "Old logs cleaned" >> $REPORT

# Create sample log file (simulation)
touch $LOG_DIR/sample_$(date +%F).log

echo "Automation Completed" >> $REPORT