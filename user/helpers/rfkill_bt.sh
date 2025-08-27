#!/usr/bin/env bash
set -euo pipefail
state=${1:-}
if [[ "$state" != "on" && "$state" != "off" ]]; then
  echo "usage: rfkill_bt.sh <on|off>" >&2
  exit 2
fi
if command -v rfkill >/dev/null 2>&1; then
  if [[ "$state" == "off" ]]; then
    rfkill block bluetooth || true
  else
    rfkill unblock bluetooth || true
  fi
  echo "bluetooth ${state}"
else
  echo "rfkill not found" >&2
  exit 127
fi

