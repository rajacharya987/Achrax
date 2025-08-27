#!/usr/bin/env bash
set -euo pipefail
name=${1:-$(date +%Y%m%d-%H%M%S)}
SNAP_DIR="/achrax/snapshots"
SRC="/"
mkdir -p "$SNAP_DIR"
sudo btrfs subvolume snapshot -r "$SRC" "$SNAP_DIR/$name"
echo "snapshot created: $name"

