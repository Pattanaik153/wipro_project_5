#!/bin/bash
set -e
trap 'echo "Error on line $LINENO"; exit 1' ERR

BACKUP_SRC="/home/gudul/Documents"
BACKUP_DEST="/home/gudul/backup_$(date +%Y%m%d_%H%M%S).tar.gz"

if [ -d "$BACKUP_SRC" ]; then
    echo "Backing up $BACKUP_SRC ..."
    tar -czf "$BACKUP_DEST" "$BACKUP_SRC"
    echo "✅ Backup completed: $BACKUP_DEST"
else
    echo "⚠️ Directory $BACKUP_SRC not found — skipping backup."
fi
