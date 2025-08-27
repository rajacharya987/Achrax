#!/usr/bin/env bash
set -euo pipefail
# Prototype: requires archiso on Arch-based build host
PROFILE_DIR="$(dirname "$0")/profile"
OUT_DIR="$(pwd)/out"
mkdir -p "$OUT_DIR"
if ! command -v mkarchiso >/dev/null 2>&1; then
  echo "mkarchiso not found; install archiso" >&2
  exit 127
fi
mkarchiso -v -o "$OUT_DIR" "$PROFILE_DIR"

