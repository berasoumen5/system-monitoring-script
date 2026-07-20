#!/bin/bash

DISK_THRESHOLD=40
MEMORY_THRESHOLD=40
LOG_FILE="monitor.log"

echo "========================================"
echo "System Monitoring Report"
echo "Date: $(date)"
echo "========================================"

############################################
# Disk Usage
############################################

disk_usage=$(df / | awk 'NR==2 {print $5}' | sed 's/%//')

echo ""
echo "Disk Usage : ${disk_usage}%"

if [ "$disk_usage" -ge "$DISK_THRESHOLD" ]
then
    echo "ALERT: Disk usage exceeded ${DISK_THRESHOLD}%"
    echo "$(date) : ALERT - Disk usage ${disk_usage}%" >> "$LOG_FILE"
else
    echo "Disk usage is normal."
fi

