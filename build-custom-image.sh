#!/bin/bash
set -e

# Custom image name
IMAGE_NAME="docker.dev.niuchart.com:8082/public/easzlab/kubeasz:3.7.1-fork2"

echo "Building and pushing custom image: $IMAGE_NAME"
# Use docker buildx for multi-arch support
docker buildx build --platform linux/amd64,linux/arm64 -t "$IMAGE_NAME" -f Dockerfile.custom --push .

echo "Done."
