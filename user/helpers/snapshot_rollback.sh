#!/usr/bin/env bash
set -euo pipefail
name=${1:-}
if [[ -z "$name" ]]; then
  echo "usage: snapshot_rollback.sh <snapshot-name>" >&2
  exit 2
fi
SNAP_DIR="/achrax/snapshots"
if [[ ! -d "$SNAP_DIR/$name" && ! -e "$SNAP_DIR/$name" ]]; then
  echo "snapshot not found: $name" >&2
  exit 1
fi
echo "WARNING: rollback is disruptive; implement offline rollback flow"
exit 0

