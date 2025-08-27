#!/usr/bin/env bash
set -euo pipefail
state=${1:-}
if [[ "$state" != "on" && "$state" != "off" ]]; then
  echo "usage: camera_toggle.sh <on|off>" >&2
  exit 2
fi
if command -v rfkill >/dev/null 2>&1 && rfkill list | grep -qi camera; then
  if [[ "$state" == "off" ]]; then
    rfkill block camera || true
  else
    rfkill unblock camera || true
  fi
  echo "camera ${state} via rfkill"
  exit 0
fi
# Fallback to uvcvideo driver
if [[ "$state" == "off" ]]; then
  sudo modprobe -r uvcvideo || true
  echo "camera modules removed (uvcvideo)"
else
  sudo modprobe uvcvideo || true
  echo "camera modules loaded (uvcvideo)"
fi

