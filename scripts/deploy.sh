#!/usr/bin/env bash
set -euo pipefail

IMAGE="$1" # ghcr.io/ORG/REPO/secure-app-sample:SHA
APP_NAME="secure-app"

docker pull "$IMAGE"
docker rm -f "$APP_NAME" || true
docker run -d --name "$APP_NAME" -p 80:3000 --env-file /opt/secure-app/.env --restart unless-stopped "$IMAGE"
curl -sf http://localhost/health
