#!/usr/bin/env bash
set -euo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/../.." && pwd)"
GHOST_CORE="${ROOT_DIR}/current/core/server"

if [ ! -d "${GHOST_CORE}" ]; then
    echo "Ghost core not found at ${GHOST_CORE}; skipping."
    exit 0
fi

cp "${ROOT_DIR}/customizations/emails/base-styles.hbs" \
   "${GHOST_CORE}/lib/email-rendering/partials/base-styles.hbs"

cp "${ROOT_DIR}"/customizations/emails/members/*.js \
   "${GHOST_CORE}/services/members/emails/"

echo "Applied Laravo email customizations to ${GHOST_CORE}."
