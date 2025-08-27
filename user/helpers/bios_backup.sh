#!/usr/bin/env bash
set -euo pipefail
out=${1:-/home/dedsec/Downloads/kernel/boot/bios_backup.img}
mkdir -p "$(dirname "$out")"
if mountpoint -q /sys/firmware/efi/efivars; then
  sudo tar -C /sys/firmware/efi/efivars -cf "$out" .
  echo "efi vars archived to $out"
else
  echo "efivars not mounted or system not EFI" >&2
  exit 1
fi

