#!/usr/bin/env bash
set -euo pipefail
subvol_path=${1:-}
if [[ -z "$subvol_path" ]]; then
  echo "usage: btrfs_set_default.sh <subvol-absolute-path>" >&2
  exit 2
fi
if ! command -v btrfs >/dev/null 2>&1; then
  echo "btrfs command not found" >&2
  exit 127
fi
if [[ ! -d "$subvol_path" ]]; then
  echo "subvolume path not found: $subvol_path" >&2
  exit 1
fi
# Show info then set default; this typically requires running from the filesystem root mount
sudo btrfs subvolume get-default /
echo "setting default to: $subvol_path"
sudo btrfs subvolume set-default "$subvol_path" /
sudo btrfs subvolume get-default /
echo "default subvolume updated; reboot required to take effect"

