#!/usr/bin/env bash
set -euo pipefail
watts=${1:-}
if [[ -z "$watts" ]]; then
  echo "usage: gpu_amd_power.sh <watts>" >&2
  exit 2
fi
# Common sysfs for amdgpu power cap (may vary by model)
paths=(/sys/class/drm/card*/device/hwmon/hwmon*/power1_cap)
found=0
for p in ${paths[@]}; do
  if [[ -f "$p" ]]; then
    val=$(( watts * 1000000 ))
    echo "$val" | sudo tee "$p" >/dev/null || true
    echo "set $(basename $(dirname "$p"))/power1_cap to ${watts}W"
    found=1
  fi
done
if [[ $found -eq 0 ]]; then
  echo "no AMD power cap sysfs found" >&2
  exit 1
fi

