#!/usr/bin/env bash
set -euo pipefail
image=${1:-}
if [[ -z "$image" ]]; then
  echo "usage: firmware_update.sh <cab|bin|rom>" >&2
  exit 2
fi
if command -v fwupdtool >/dev/null 2>&1; then
  echo "fwupdtool update from: $image"
  # Real flashing requires validation and model checks; placeholder logs only
  exit 0
elif command -v flashrom >/dev/null 2>&1; then
  echo "flashrom would write: $image (not executing)"
  exit 0
else
  echo "neither fwupdtool nor flashrom available" >&2
  exit 127
fi

