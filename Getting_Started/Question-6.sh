#!/bin/bash
set -euo pipefail
EXIT_CODE=0
services=("$@")

logfile="service-monitoring.log"
log(){
    local level=$1
    local service=$2
    local message=$3
    local timestamp
    timestamp="$(date '+%Y-%m-%d %H:%M:%S')"
    echo " ["$timestamp"] ["$level"] $service  $message " | tee -a  "$logfile"
}


if [[ $# -eq 0 ]]; then
    echo "Usage: $0 <service1> <service2>" >&2
    exit 1
fi 
	
for service in "${services[@]}"; do
    if systemctl is-active --quiet "$service"; then
        log "OK" "$service" "is running"
    else
        log "WARN" "$service" "is down - attempting restart..."
        echo "Would run: sudo systemctl restart $service"
        EXIT_CODE=1
    fi
done

exit "$EXIT_CODE"
