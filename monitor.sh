#!/bin/bash

while true
do
    clear

    echo "===================================="
    echo "         LINUX SYSTEM MONITOR"
    echo "===================================="

    echo ""
    echo "1. CPU USAGE"
    top -bn1 | grep "%Cpu" | head -1

    echo ""
    echo "2. RAM USAGE"
    free -h

    echo ""
    echo "3. DISK USAGE"
    df -h /

    echo ""
    echo "4. TOP 5 MEMORY USING PROCESSES"
    ps aux --sort=-%mem | head -6

    echo ""
    echo "Refreshing every 5 seconds..."

    sleep 5
done
