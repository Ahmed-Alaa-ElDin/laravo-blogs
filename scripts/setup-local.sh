#!/usr/bin/env bash
set -euo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "${ROOT_DIR}"

if [ ! -f "config.development.json" ]; then
    cp config/config.development.example.json config.development.json
    echo "Created config.development.json from example."
fi

if [ -x "customizations/patches/apply-email-customizations.sh" ]; then
    ./customizations/patches/apply-email-customizations.sh
fi

echo "Local setup ready. Start Ghost with: ghost start"
