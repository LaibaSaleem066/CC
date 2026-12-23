#!/bin/bash
set -euo pipefail

S3_BUCKET="secure-gitea-platform-backups-145585a4"
DATA_DIR="/opt/gitea/data"
RESTORE_TMP="/tmp/gitea-restore.tar.gz"

if [ $# -lt 1 ]; then
    echo "Usage: $0 <s3-backup-object-name>"
    exit 1
fi

BACKUP_OBJECT="$1"
echo "WARNING: This will overwrite Gitea data in $DATA_DIR with s3://${S3_BUCKET}/${BACKUP_OBJECT}"
read -r -p "Type 'YES' to confirm restore: " CONFIRM

if [ "$CONFIRM" != "YES" ]; then
    echo "Restore cancelled."
    exit 0
fi

aws s3 cp "s3://${S3_BUCKET}/${BACKUP_OBJECT}" "$RESTORE_TMP" --region ap-southeast-2
docker compose -f /opt/gitea/docker-compose.yml down
rm -rf "${DATA_DIR:?}"/*
tar -xzf "$RESTORE_TMP" -C "$DATA_DIR"
chown -R 1000:1000 "$DATA_DIR"
docker compose -f /opt/gitea/docker-compose.yml up -d
rm -f "$RESTORE_TMP"
echo "Restore completed successfully from ${BACKUP_OBJECT}."
