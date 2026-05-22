#!/bin/bash
set -euo pipefail

IMAGE="${IMAGE:-<your-dockerhub-user>/java-ci-cd:latest}"
CONTAINER_NAME="simple-java-app"

docker pull "$IMAGE"

docker stop "$CONTAINER_NAME" 2>/dev/null || true
docker rm "$CONTAINER_NAME" 2>/dev/null || true

docker run -d --name "$CONTAINER_NAME" -p 80:8080 "$IMAGE"
