#!/bin/bash

#disk space checker
#Uses a single command to display the total, used, and available disk space on your system's drives in a human-readable format (like G for gigabytes and M for megabytes, instead of raw blocks).

set -euo pipefail

df -h 
