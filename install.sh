#!/usr/bin/env bash

# Install prere1q
sudo apt update && sudo apt install -y wget parted gzip pigz xz-utils udev e2fsprogs

# Install script
wget https://raw.githubusercontent.com/Drewsif/PiShrink/master/pishrink.sh
chmod +x pishrink.sh
sudo mv pishrink.sh /usr/local/bin/pishrink

echo "Restart for shell to find the executable pioshrink"
