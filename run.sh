#!/usr/bin/env bash

xhost +local:docker

docker run -it \
    --rm \
    --name spyder \
    -e DISPLAY=$DISPLAY \
    -e QT_X11_NO_MITSHM=1 \
    --device /dev/dri \
    -v /tmp/.X11-unix:/tmp/.X11-unix \
    -v $HOME:/home/user \
    -v $(pwd):/workspace \
    --network host \
    rom_robotics/spyder:v1