#!/usr/bin/env bash
set -euo pipefail
state=${1:-}
if [[ "$state" != "on" && "$state" != "off" ]]; then
  echo "usage: rfkill_toggle.sh <on|off>" >&2
  exit 2
fi

# Function to echo outcome and exit 0 on success
_done() { echo "wifi ${state} via $1"; exit 0; }

# 1) NetworkManager
if command -v nmcli >/dev/null 2>&1 && systemctl is-active --quiet NetworkManager; then
  if [[ "$state" == "off" ]]; then
    sudo -n nmcli radio wifi off || true
  else
    sudo -n nmcli radio wifi on || true
  fi
  _done nmcli
fi

# 2) iwd (iwctl)
if command -v iwctl >/dev/null 2>&1 && systemctl is-active --quiet iwd; then
  # Find first wifi device
  dev=$(iwctl device list 2>/dev/null | awk '/station/ || /wifi/ {print $1; exit}')
  if [[ -n "${dev:-}" ]]; then
    if [[ "$state" == "off" ]]; then
      sudo -n iwctl device "$dev" set-property Powered off || true
    else
      sudo -n iwctl device "$dev" set-property Powered on || true
    fi
    _done iwctl
  fi
fi

# 3) ConnMan
if command -v connmanctl >/dev/null 2>&1 && systemctl is-active --quiet connman; then
  if [[ "$state" == "off" ]]; then
    sudo -n connmanctl disable wifi || true
  else
    sudo -n connmanctl enable wifi || true
  fi
  _done connman
fi

# 4) rfkill
if command -v rfkill >/dev/null 2>&1; then
  if [[ "$state" == "off" ]]; then
    sudo -n rfkill block wifi || true
  else
    sudo -n rfkill unblock wifi || true
  fi
  _done rfkill
fi

# 5) ip link fallback
iface=""
if command -v iw >/dev/null 2>&1; then
  iface=$(iw dev 2>/dev/null | awk '/Interface/{print $2; exit}')
fi
if [[ -z "$iface" ]]; then
  iface=$(ip -o link show | awk -F': ' '/wl/ {print $2; exit}')
fi
if [[ -n "$iface" ]]; then
  if [[ "$state" == "off" ]]; then
    sudo -n ip link set "$iface" down || true
  else
    sudo -n ip link set "$iface" up || true
  fi
  _done "ip-link($iface)"
fi

echo "could not determine wifi interface or toggle method" >&2
exit 1

