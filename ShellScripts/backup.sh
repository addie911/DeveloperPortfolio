#!/usr/bin/env bash
# ============================================================
#  backup.sh — Compressed folder backup
#  Author : Aditya Devgan
#  Roll No: 2601060021
#  Course : CSE103 (CO2)
#  Usage  : ./backup.sh <source-folder>
# ============================================================
set -u

# 1. Require exactly one argument.
if [ "$#" -lt 1 ]; then
    echo "Usage: ./backup.sh <folder>"
    exit 1
fi

SOURCE="$1"

# 2. The source must be an existing directory.
if [ ! -d "$SOURCE" ]; then
    echo "Error: folder '$SOURCE' does not exist." >&2
    exit 1
fi

# 3. Prepare the backup destination.
BACKUP_DIR="$HOME/DeveloperPortfolio_Backups"
mkdir -p "$BACKUP_DIR"

TIMESTAMP="$(date '+%Y-%m-%d_%H-%M-%S')"
ARCHIVE="$BACKUP_DIR/backup_${TIMESTAMP}.tar.gz"
SOURCE_ABS="$(cd "$SOURCE" && pwd)"
SOURCE_PARENT="$(dirname "$SOURCE_ABS")"
SOURCE_NAME="$(basename "$SOURCE_ABS")"

# 4. Create the archive and report the result.
if tar -czf "$ARCHIVE" -C "$SOURCE_PARENT" "$SOURCE_NAME"; then
    SIZE="$(du -h "$ARCHIVE" | cut -f1)"
    echo "Backup created successfully."
    echo "  File   : $ARCHIVE"
    echo "  Size   : $SIZE"
    echo "  Source : $SOURCE_ABS"
    echo "$(date '+%Y-%m-%d %H:%M:%S') | SUCCESS | $ARCHIVE | $SIZE | $SOURCE_ABS" >> "$BACKUP_DIR/backup.log"
else
    echo "Error: backup failed for '$SOURCE_ABS'." >&2
    echo "$(date '+%Y-%m-%d %H:%M:%S') | FAILED | $SOURCE_ABS" >> "$BACKUP_DIR/backup.log"
    exit 1
fi
