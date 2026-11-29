#!/bin/bash
# backup.sh - Backup a folder into a .tar.gz file

if [ $# -ne 1 ]; then
    echo "Usage: $0 <folder_to_backup>"
    exit 1
fi

if [ ! -d "$1" ]; then
    echo "Error: Folder does not exist!"
    exit 1
fi

FOLDER=$1
DATE=$(date +%Y%m%d_%H%M%S)
BACKUP_FILE="backup_${DATE}.tar.gz"

tar -czf "$BACKUP_FILE" "$FOLDER"

echo "Backup created: $BACKUP_FILE"
