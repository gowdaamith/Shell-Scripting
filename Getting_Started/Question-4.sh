#!/bin/bash

# looping over all your drives automatically instead of checking one
set -euo pipefail

if [[ $# -eq 0 ]]; then
    echo "Usage: $0 <mount1> [mount2 ...]" >&2
    exit 1
fi

MOUNTS=("$@")

for mount in "${MOUNTS[@]}"; do
    if [[ ! -d "$mount" ]]; then
        echo "SKIP: $mount not found"
        continue
    fi

    USAGE=$(df -h "$mount" | awk 'NR==2 {print $5}' | tr -d '%')

    if [[ "$USAGE" -gt 90 ]]; then
        echo "CRITICAL: $mount is at ${USAGE}%!"
    elif [[ "$USAGE" -gt 80 ]]; then
        echo "WARNING: $mount is at ${USAGE}%."
    else
        echo "OK: $mount is at ${USAGE}%."
    fi
done
