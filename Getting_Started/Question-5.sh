#!/bin/bash
set -euo pipefail

#adding functions, timestamps, and saving alerts to a log file
# you also add the exit code status to this 

LOG_FILE="disk_alerts.log"
EXIT_CODE=0
# Function 1: Print the time stamp and append it to the log and save in in the log file

# checking of thee log
log(){
    local level="$1"
    local message="$2"
    local timestamp
    timestamp="$(date '+%Y-%m-%d %H:%M:%S')"
    echo "[$timestamp] [$level] $message" | tee -a "$L0G_FILEI"
}

#checking of the mount
check_mount(){
    local mount="$1"
    if [[ ! -d "${mount}" ]]; then  
        log "SKIP" "$mount not found"
	return 0
    fi
    local usage
    usage=$(df -h "$mount" | awk 'NR==2 {print $5}' | tr -d '%')
    if [[ "$usage" -gt 90 ]]; then
        log "CRITICAL" "$mount is at $usage%!"
	EXIT_CODE=2
    elif [[ "$usage" -gt 80 ]]; then
        log "WARNING" "$mount is at ${usage}%."
	EXIT_CODE=1
    else
        echo "OK: $mount is at ${usage}%."
    fi
}

# main exexution

if [[ $# -eq 0 ]]; then
    echo "Usage: $0 <mount1> [mount2 ...]" >&2
    exit 1
fi

for mount in "$@"; do
    check_mount "$mount"
done

exit "$EXIT_CODE"


