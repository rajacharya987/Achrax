#!/usr/bin/env bash
set -euo pipefail
name=${1:-}
if [[ -z "$name" ]]; then
  echo "usage: set_hostname.sh <name>" >&2
  exit 2
fi
sudo hostnamectl set-hostname "$name"
echo "hostname set to $name"

