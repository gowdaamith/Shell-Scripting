#!/bin/bash
set -euo pipefail

#Uses a pipe (|) and grep to show only the line for your root filesystem (/)

echo " checking disk space.."

df -h |  grep "^/dev/"
