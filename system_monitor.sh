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

############################################
# Memory Usage
############################################

memory_usage=$(free | awk '/Mem:/ {printf("%.0f"), $3/$2*100}')

echo ""
echo "Memory Usage : ${memory_usage}%"

if [ "$memory_usage" -ge "$MEMORY_THRESHOLD" ]
then
    echo "ALERT: Memory usage exceeded ${MEMORY_THRESHOLD}%"
    echo "$(date) : ALERT - Memory usage ${memory_usage}%" >> "$LOG_FILE"
else
    echo "Memory usage is normal."
fi

############################################
# Top CPU Processes
############################################

echo ""
echo "Top 5 CPU Consuming Processes"

ps -eo pid,ppid,cmd,%mem,%cpu --sort=-%cpu | head -6

############################################
# Top Memory Processes
############################################

echo ""
echo "Top 5 Memory Consuming Processes"

ps -eo pid,ppid,cmd,%mem,%cpu --sort=-%mem | head -6

echo ""
echo "Monitoring Completed."

