#!/bin/bash

#Before an app starts in CI/CD or a container, you need to verify that required environment variables are set (not empty).

set -euo pipefail

if [[ "$#" -eq 0 ]]; then
    echo "Usage: $0 <VAR_NAME_1> [VAR_NAME_2 ...]" >&2
    exit 1
fi

EXIT_CODE=0

REQUIRED_VARS=("$@")

for var in "${REQUIRED_VARS[@]}"; do
    if [[ -z "${!var:-}" ]]; then
        echo "the variable $var is empty and you have to set it"
	EXIT_CODE=1
    else
	echo "the variabe is set "
    fi
done

exit "$EXIT_CODE"

