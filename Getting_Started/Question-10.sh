#!/bin/bash
set -euo pipefail

directory_path="${1:-}"
days_old="${2:-7}"
dry_run="${3:-}"

if [[ -z "$directory_path" ]]; then
    echo "Usage: $0 <directory> [days_old] [--dry-run]" >&2
    exit 1
fi

if [[ ! -d "$directory_path" ]]; then
    echo "Error: directory not found: $directory_path" >&2
    exit 1
fi

mapfile -t old_files < <(find "$directory_path" -type f -name "*.log" -mtime +"$days_old")

if [[ "${#old_files[@]}" -eq 0 ]]; then
    echo "No .log files older than $days_old days found in $directory_path."
    exit 0
fi

if [[ "$dry_run" == "--dry-run" ]]; then
    echo "[DRY RUN] Would archive and delete ${#old_files[@]} file(s):"
    printf '%s\n' "${old_files[@]}"
    exit 0
fi

archive_name="logs_backup_$(date '+%Y%m%d_%H%M%S').tar.gz"
tar -czf "$archive_name" "${old_files[@]}"
rm -f "${old_files[@]}"

echo "Archived ${#old_files[@]} file(s) to $archive_name and deleted originals."
