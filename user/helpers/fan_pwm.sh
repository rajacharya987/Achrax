#!/usr/bin/env bash
set -euo pipefail
percent=${1:-}
if [[ -z "$percent" || "$percent" -lt 0 || "$percent" -gt 100 ]]; then
  echo "usage: fan_pwm.sh <0-100>" >&2
  exit 2
fi
found=0
for base in /sys/class/hwmon/hwmon*; do
  for fan in "$base"/pwm*; do
    [[ -f "$fan" ]] || continue
    # Enable manual if available
    mode="${fan%pwm*}pwm1_enable"
    if [[ -f "$mode" ]]; then
      echo 1 | sudo tee "$mode" >/dev/null || true
    fi
    # Convert percent to 0-255
    val=$(( percent * 255 / 100 ))
    echo "$val" | sudo tee "$fan" >/dev/null || true
    echo "set $(basename "$fan") to ${percent}%"
    found=1
  done
done
if [[ $found -eq 0 ]]; then
  echo "no pwm controls found" >&2
  exit 1
fi

