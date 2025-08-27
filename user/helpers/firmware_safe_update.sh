#!/usr/bin/env bash
set -euo pipefail
image=${1:-}
flag=${2:-}
if [[ -z "$image" ]]; then
  echo "usage: firmware_safe_update.sh <image> [--force]" >&2
  exit 2
fi
ROOT="/home/dedsec/Downloads/kernel"
LOG_DIR="$ROOT/logs"
mkdir -p "$LOG_DIR"
STAMP=$(date +%Y%m%d-%H%M%S)
LOG="$LOG_DIR/firmware_$STAMP.log"
exec > >(tee -a "$LOG") 2>&1

# Pre-checks
if [[ ! -f "$image" ]]; then
  echo "image not found: $image" >&2
  exit 1
fi
sha256sum "$image"

# Backup BIOS variables
"$ROOT/user/helpers/bios_backup.sh" "$ROOT/boot/bios_backup_$STAMP.tar" || true

# Create filesystem snapshot
if command -v btrfs >/dev/null 2>&1; then
  "$ROOT/user/helpers/snapshot_create.sh" "pre-firmware-$STAMP" || true
else
  echo "btrfs not available; skipping snapshot" >&2
fi

echo "prepared backups; to flash, pass --force or set ACHRAX_ALLOW_FLASH=1"
if [[ "${flag:-}" != "--force" && "${ACHRAX_ALLOW_FLASH:-0}" != "1" ]]; then
  echo "DRY RUN ONLY"
  exit 0
fi

# Execute underlying updater (may still be non-destructive in this prototype)
"$ROOT/user/helpers/firmware_update.sh" "$image"

