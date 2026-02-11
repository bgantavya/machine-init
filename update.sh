#!/bin/bash

sudo apt update
sudo apt upgrade -y
sudo apt clean
sudo apt autoremove --purge -y
#!/usr/bin/env bash

set -euo pipefail
echo "Starting update..."

sudo apt update
sudo DEBIAN_FRONTEND=noninteractive apt upgrade -y

sudo apt autoremove --purge -y
sudo apt clean
echo "update completed."

if [ -f /var/run/reboot-required ]; then
    echo "Reboot."
fi
