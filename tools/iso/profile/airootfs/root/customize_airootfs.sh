#!/usr/bin/env bash
set -euo pipefail
# Runs inside airootfs context during archiso build

# Install achrax files
mkdir -p /etc/achrax /usr/bin /usr/lib/systemd/system
cp -a /build/achrax/user/achraxd /usr/bin/achraxd
cp -a /build/achrax/user/achraxctl /usr/bin/achraxctl
cp -a /build/achrax/user/achraxd.service /usr/lib/systemd/system/achraxd.service
cp -a /build/achrax/config/devices.yaml /etc/achrax/devices.yaml
cp -a /build/achrax/config/network.ini /etc/achrax/network.ini

# Enable service
systemctl enable achraxd || true

