#!/usr/bin/env bash

set -e

IMAGE_NAME="romrobotics/spyder"
IMAGE_TAG="v1"

echo "========================================"
echo "Building ${IMAGE_NAME}:${IMAGE_TAG}"
echo "========================================"

docker build \
    --pull \
    --rm \
    -t ${IMAGE_NAME}:${IMAGE_TAG} \
    .

echo ""
echo "========================================"
echo "Build Complete!"
echo "========================================"

docker images | grep spyder

echo ""
echo "Run using:"
echo ""
echo "xhost +local:docker"
echo ""
echo "docker run -it --rm \\"
echo "    -e DISPLAY=\$DISPLAY \\"
echo "    -v /tmp/.X11-unix:/tmp/.X11-unix \\"
echo "    -v \$HOME:/home/user \\"
echo "    -v \$(pwd):/workspace \\"
echo "    ${IMAGE_NAME}:${IMAGE_TAG}"
