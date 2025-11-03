#!/usr/bin/env bash

# https://forums.raspberrypi.com/viewtopic.php?t=46911
IMAGE_PATH=/home/$(whoami)/image-pi-pihole-unbound-caddy-$(date +%d%m%y).img
DEVICE_NAME=/dev/sdd

# update device name before running
sudo dd bs=4M if=$DEVICE_NAME status=progress of=$IMAGE_PATH

# shrink image size
# -a multi cxore parallel
# -z gzip compression
sudo pishrink -az $IMAGE_PATH
