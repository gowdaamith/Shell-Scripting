#!/bin/bash
set -euo pipefail

#add a variable and an if-statement to alert on high disk usage

value=$(df -h / | awk  'NR==2 {print $5}' | tr -d '%')


if [[ $value -gt 90 ]]; then
    echo " critical:  disk usage is above 90%"
elif [[ "$value" -gt 80 ]]; then
    echo "Warning: Disk usage is above 80%"
else
    echo " OK : Disk usage is healthy."
fi    
