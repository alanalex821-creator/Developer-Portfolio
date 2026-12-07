#!/bin/bash
# Author: <your name>
# Description: Creates a timestamped compressed backup of a folder

BACKUP_DIR="$HOME/DeveloperPortfolio_Backups"
LOG_FILE="$BACKUP_DIR/backup.log"

# 1. Argument check
if [ $# -eq 0 ]; then
    echo "Usage: ./backup.sh <folder>"
    exit 1
fi

SRC="$1"

# 2. Folder existence check
if [ ! -d "$SRC" ]; then
    echo "Error: folder '$SRC' does not exist."
    exit 1
fi

# 3. Create backup
mkdir -p "$BACKUP_DIR"
TS=$(date '+%Y-%m-%d_%H-%M-%S')
FILE="backup_${TS}.tar.gz"

if tar -czf "$BACKUP_DIR/$FILE" -C "$(dirname "$SRC")" "$(basename "$SRC")"; then
    SIZE=$(du -h "$BACKUP_DIR/$FILE" | cut -f1)
    echo "Backup successful!"
    echo "File : $FILE"
    echo "Size : $SIZE"
    echo "[$(date '+%Y-%m-%d %H:%M:%S')] SUCCESS: $SRC -> $FILE ($SIZE)" >> "$LOG_FILE"
else
    echo "Backup failed!"
    echo "[$(date '+%Y-%m-%d %H:%M:%S')] FAILED: $SRC" >> "$LOG_FILE"
    exit 1
fi
