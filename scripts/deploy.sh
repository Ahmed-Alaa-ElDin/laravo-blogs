#!/usr/bin/env bash
set -euo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
QUADLET_TARGET="/etc/containers/systemd"

echo "Building Laravo Ghost container image..."
podman build -t localhost/laravo-ghost:latest -f "${ROOT_DIR}/Containerfile" "${ROOT_DIR}"

echo "Syncing Quadlet units..."
sudo mkdir -p "${QUADLET_TARGET}"
sudo cp "${ROOT_DIR}"/deployment/quadlet/* "${QUADLET_TARGET}/"

echo "Reloading systemd and restarting Ghost..."
sudo systemctl daemon-reload
sudo systemctl restart ghost-db.service ghost.service

echo "Deployment complete."
