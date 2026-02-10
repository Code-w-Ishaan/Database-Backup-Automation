#!/bin/bash

# ==========================================
# Automated Database Backup Script
# Author: Ishaan Kalantre
# ==========================================

# 1. CONFIGURATION
DB_NAME="company_db"
BACKUP_DIR="$HOME/DB_Backup/backups"
DATE=$(date +%Y-%m-%d_%H-%M-%S)
BACKUP_FILE="$BACKUP_DIR/$DB_NAME-$DATE.sql"

# Create backup directory if it doesn't exist
mkdir -p $BACKUP_DIR

echo "[+] Starting Backup for database: $DB_NAME"

# 2. CREATE DATABASE DUMP
# using sudo to bypass password prompt for this local test
sudo mysqldump $DB_NAME > $BACKUP_FILE

if [ $? -eq 0 ]; then
    echo "[+] Database backup successful: $BACKUP_FILE"

    # 3. COMPRESS THE BACKUP (Save Space)
    gzip $BACKUP_FILE
    echo "[+] Backup compressed: $BACKUP_FILE.gz"

    # 4. DELETE BACKUPS OLDER THAN 7 DAYS (Retention Policy)
    # (This line finds files ending in .gz older than 7 days and deletes them)
    find $BACKUP_DIR -type f -name "*.gz" -mtime +7 -exec rm {} \;
else
    echo "[-] CRITICAL ERROR: Backup failed!"
fi

echo "--- BACKUP PROCESS COMPLETE ---"
