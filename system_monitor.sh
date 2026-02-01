#!/bin/bash

#!/bin/bash

LOGFILE="system_monitor.log"

while true
do
    echo "=============================="
    echo "   LINUX SYSTEM MONITOR"
    echo "=============================="
    echo "1. CPU Usage"
    echo "2. Memory Usage"
    echo "3. Disk Usage"
    echo "4. Service Status (ssh)"
    echo "5. Full System Report"
    echo "6. Exit"
    echo "------------------------------"
    read -p "Enter your choice: " choice

    echo "[$(date)] Choice selected: $choice" >> $LOGFILE

    case $choice in
        1)
            echo "CPU Usage:"
            top -bn1 | grep "Cpu(s)"
            ;;
        2)
            echo "Memory Usage:"
            free -h
            ;;
        3)
            echo "Disk Usage:"
            df -h /
            ;;
        4)
            echo "Service Status (ssh):"
            systemctl is-active ssh
            ;;
        5)
            echo "===== FULL SYSTEM REPORT ====="
            date
            top -bn1 | grep "Cpu(s)"
            free -h
            df -h /
            systemctl is-active ssh
            ;;
        6)
            echo "Exiting..."
            break
            ;;
        *)
            echo "Invalid choice. Try again."
            ;;
    esac
done

