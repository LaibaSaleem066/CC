#!/bin/bash
set -euo pipefail

BACKUP_DIR="/opt/gitea/backups"
DATA_DIR="/opt/gitea/data"
S3_BUCKET="secure-gitea-platform-backups-145585a4"
DATE=$(date +"%Y-%m-%d_%H-%M-%S")
ARCHIVE_NAME="gitea-backup-${DATE}.tar.gz"
LOG_FILE="/var/log/gitea-backup.log"

mkdir -p "$BACKUP_DIR"

echo "[$(date)] Starting Gitea backup: $ARCHIVE_NAME" | tee -a "$LOG_FILE"

if tar -czf "${BACKUP_DIR}/${ARCHIVE_NAME}" -C "$DATA_DIR" .; then
    echo "[$(date)] Archive created successfully: ${BACKUP_DIR}/${ARCHIVE_NAME}" | tee -a "$LOG_FILE"
else
    echo "[$(date)] ERROR: Failed to create archive" | tee -a "$LOG_FILE"
    exit 1
fi

if aws s3 cp "${BACKUP_DIR}/${ARCHIVE_NAME}" "s3://${S3_BUCKET}/${ARCHIVE_NAME}" --region ap-southeast-2; then
    echo "[$(date)] SUCCESS: Uploaded to s3://${S3_BUCKET}/${ARCHIVE_NAME}" | tee -a "$LOG_FILE"
else
    echo "[$(date)] WARNING: S3 upload failed (check IAM/AWS credentials)" | tee -a "$LOG_FILE"
fi
