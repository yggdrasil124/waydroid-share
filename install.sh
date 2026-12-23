#!/bin/bash
# Install the Waydroid "android" shared folder. Run as root:
#   sudo bash /home/yggdrasil124/Work/waydroid-share/install.sh
set -euo pipefail

HERE="$(cd "$(dirname "$0")" && pwd)"

install -m 0755 "$HERE/waydroid-share-android" /usr/local/bin/waydroid-share-android
install -m 0644 "$HERE/waydroid-share-android.service" /etc/systemd/system/waydroid-share-android.service

systemctl daemon-reload
systemctl enable waydroid-share-android.service
systemctl restart waydroid-share-android.service

echo "Installed. Host folder: /home/yggdrasil124/android"
echo "In Waydroid it appears as: /sdcard/AndroidShare"
systemctl status --no-pager waydroid-share-android.service || true
