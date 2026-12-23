#!/bin/bash
set -euo pipefail

if [[ $# -lt 2 ]]; then
    echo "Usage: $0 <source_dir> <destination_dir>" >&2
    exit 1
fi

SRC="$1"
DEST="$2"

if [[ ! -d "$SRC" ]]; then
    echo "Error: source directory does not exist: $SRC" >&2
    exit 1
fi

mkdir -p "$DEST"

TIMESTAMP="$(date '+%Y-%m-%d_%H-%M-%S')"
ARCHIVE="$DEST/backup_${TIMESTAMP}.tar.gz"

tar -czf "$ARCHIVE" -C "$SRC" .

SIZE="$(du -h "$ARCHIVE" | cut -f1)"
echo "[OK] Backup created: $ARCHIVE ($SIZE)"

# Remove backups older than 7 days
find "$DEST" -name "backup_*.tar.gz" -type f -mtime +7 -delete
echo "[OK] Cleanup complete (removed backups older than 7 days)."
