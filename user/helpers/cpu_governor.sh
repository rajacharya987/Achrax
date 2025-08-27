#!/usr/bin/env bash
set -euo pipefail
gov=${1:-}
if [[ -z "$gov" ]]; then
  echo "usage: cpu_governor.sh <performance|powersave|schedutil>" >&2
  exit 2
fi
if [[ ! -d /sys/devices/system/cpu ]]; then
  echo "no cpu sysfs" >&2
  exit 1
fi
for p in /sys/devices/system/cpu/cpu[0-9]*/cpufreq/scaling_governor; do
  [[ -f "$p" ]] || continue
  echo "$gov" | sudo tee "$p" >/dev/null || true
  echo "set $(basename $(dirname $p)) to $gov"
done

