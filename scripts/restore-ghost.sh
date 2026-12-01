#!/usr/bin/env bash
set -euo pipefail

if [ $# -lt 1 ]; then
    echo "Usage: $0 <backup-directory>"
    exit 1
fi

SOURCE_DIR="$1"

if [ ! -f "${SOURCE_DIR}/ghost-db.sql.gz" ] || [ ! -f "${SOURCE_DIR}/ghost-content.tar.gz" ]; then
    echo "Missing backup files in ${SOURCE_DIR}"
    exit 1
fi

echo "Restoring Ghost content volume..."
gzip -dc "${SOURCE_DIR}/ghost-content.tar.gz" | podman volume import ghost-content -

echo "Restoring Ghost MySQL database..."
gzip -dc "${SOURCE_DIR}/ghost-db.sql.gz" \
    | podman exec -i ghost-db sh -c 'exec mysql -u"$MYSQL_USER" -p"$MYSQL_PASSWORD" "$MYSQL_DATABASE"'

echo "Restore completed from ${SOURCE_DIR}"
