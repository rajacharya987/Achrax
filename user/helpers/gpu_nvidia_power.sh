#!/usr/bin/env bash
set -euo pipefail
watts=${1:-}
if [[ -z "$watts" ]]; then
  echo "usage: gpu_nvidia_power.sh <watts>" >&2
  exit 2
fi
if ! command -v nvidia-smi >/dev/null 2>&1; then
  echo "nvidia-smi not found" >&2
  exit 127
fi
sudo nvidia-smi -pl "$watts"
echo "nvidia power limit set to ${watts}W"

