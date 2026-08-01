#!/bin/bash

# ==== CONFIGURATION ====
APP_DIR="$HOME/ICP-3FC6C2E8-2026-REPO/app"
BACKUP_DIR="$HOME/ICP-3FC6C2E8-2026-REPO/Week1/backups"
LOG_DIR="$HOME/ICP-3FC6C2E8-2026-REPO/Week1/logs"
TIMESTAMP=$(date +"%Y-%m-%d_%H-%M-%S")
BACKUP_NAME="app_backup_$TIMESTAMP.tar.gz"
LOG_FILE="$LOG_DIR/backup.log"

# ==== ENSURE FOLDERS EXIST ====
mkdir -p "$BACKUP_DIR"
mkdir -p "$LOG_DIR"

# ==== LOGGING FUNCTION ====
log_message() {
    echo "$(date +"%Y-%m-%d %H:%M:%S") - $1" >> "$LOG_FILE"
}

# ==== ERROR HANDLING ====
if [ ! -d "$APP_DIR" ]; then
    log_message "ERROR: App directory $APP_DIR does not exist. Backup aborted."
    echo "ERROR: App directory not found. Check $LOG_FILE for details."
    exit 1
fi

# ==== RUN BACKUP ====
tar -czf "$BACKUP_DIR/$BACKUP_NAME" "$APP_DIR" 2>> "$LOG_FILE"

# ==== CHECK IF BACKUP SUCCEEDED ====
if [ $? -eq 0 ]; then
    log_message "SUCCESS: Backup created - $BACKUP_NAME"
    echo "Backup created successfully: $BACKUP_NAME"
else
    log_message "ERROR: Backup command failed for $BACKUP_NAME"
    echo "ERROR: Backup failed. Check $LOG_FILE for details."
    exit 1
fi