#!/bin/bash
# Server Performance Stats
# roadmap.sh DevOps Projects - Project #1

echo "=== Server Performance Stats ==="
echo "Host: $(hostname)"
echo "Date: $(date)"
echo ""

# CPU
cpu_usage=$(mpstat 1 1 | awk '/Average/ {print 100 - $NF}')
echo "CPU Usage: ${cpu_usage}%"

# Memory
read mem_total mem_used mem_free <<< $(free -m | awk '/Mem/ {print $2, $3, $4}')
mem_percent=$(awk "BEGIN {printf \"%.1f\", ($mem_used / $mem_total) * 100}")
echo "Memory: ${mem_used}MB used / ${mem_total}MB total (${mem_percent}%)"

# Disk
read disk_total disk_used disk_percent <<< $(df -h / | awk 'NR==2 {print $2, $3, $5}')
echo "Disk: ${disk_used} used / ${disk_total} total (${disk_percent})"

# Top 5 processes by CPU
echo ""
echo "Top 5 Processes by CPU:"
ps axo user,pid,%cpu,%mem,command --no-headers | sort -k3 -rn | head -5

# Top 5 processes by Memory
echo ""
echo "Top 5 Processes by Memory:"
ps axo user,pid,%cpu,%mem,command --no-headers | sort -k4 -rn | head -5

