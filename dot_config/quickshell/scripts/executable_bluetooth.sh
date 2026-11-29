#!/bin/bash

# This will fetch devices after scanning from bluetoothctl
# It's doing that so weirdly and complicated to keep the interactive session alive
scan_devices() {
  {
    echo "scan on"
    sleep 5
    echo "devices"
    echo "scan off"
  } |
    bluetoothctl |
    awk '/^Device/ {print $2}'
}

get_device_info() {
  local address=$1
  bluetoothctl info "$address" | jc --bluetoothctl
}

# Get all available devices
# Fetch relevant information via `bluetoothctl info`
fetch_devices() {
  scan_devices | while read -r address; do
    get_device_info "$address"
  done | jq -s 'map(.[]) | map(select(.name != ""))'
}

case "$1" in
fetch) fetch_devices ;;
esac
