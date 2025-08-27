#!/usr/bin/env bash
iso_name="achrax"
iso_label="ACHRAX_$(date +%Y%m)"
iso_publisher="Achrax"
iso_application="Achrax Live ISO"
install_dir="arch"
buildmodes=('iso')
bootmodes=('bios.syslinux.mbr' 'uefi-x64.systemd-boot.esp')
airootfs_image_type="squashfs"
airootfs_image_tool_options=('-comp' 'xz' '-b' '1M' '-Xdict-size' '1M')
file_permissions=(
  ["/etc/shadow "]="0:0:400"
)

