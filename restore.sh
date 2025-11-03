#!/usr/bin/env bash

# https://forums.raspberrypi.com/viewtopic.php?t=46911
IMAGE_PATH=/home/$(whoami)/image-pi-pihole-unbound-caddy-$(date +%d%m%y).gz
DEVICE_NAME=/dev/sdd

# update device name before running
# fdatasync: dont use cache
gzip -dc $IMAGE_PATH | sudo dd bs=4M status=progress of=$DEVICE_NAME conv=fdatasync
