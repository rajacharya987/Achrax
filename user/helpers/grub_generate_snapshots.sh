#!/usr/bin/env bash
set -euo pipefail
UUID=${1:-}
SNAP_DIR=${2:-/achrax/snapshots}
GRUB_CFG=${3:-/home/dedsec/Downloads/kernel/boot/grub.cfg}
if [[ -z "$UUID" ]]; then
  echo "usage: grub_generate_snapshots.sh <root-uuid> [snap-dir] [grub-cfg]" >&2
  exit 2
fi
{
  echo "# Snapshot entries (generated)"
  for sv in "$SNAP_DIR"/*; do
    [[ -d "$sv" ]] || continue
    name=$(basename "$sv")
    echo "menuentry 'Achrax snapshot: $name' {"
    echo "    linux /vmlinuz-linux root=/dev/disk/by-uuid/$UUID rw rootflags=subvol=$sv"
    echo "    initrd /initramfs-linux.img"
    echo "}"
  done
} >> "$GRUB_CFG"
echo "grub entries appended to $GRUB_CFG"

