#!/usr/bin/env bash
set -euo pipefail

BACKUP_DIR="${BACKUP_DIR:-/var/backups/laravo-blogs}"
TIMESTAMP="$(date +%Y%m%d-%H%M%S)"
TARGET_DIR="${BACKUP_DIR}/${TIMESTAMP}"

mkdir -p "${TARGET_DIR}"

echo "Backing up Ghost MySQL database..."
podman exec ghost-db sh -c 'exec mysqldump -u"$MYSQL_USER" -p"$MYSQL_PASSWORD" "$MYSQL_DATABASE"' \
    | gzip > "${TARGET_DIR}/ghost-db.sql.gz"

echo "Backing up Ghost content volume..."
podman volume export ghost-content | gzip > "${TARGET_DIR}/ghost-content.tar.gz"

echo "Backup completed: ${TARGET_DIR}"
