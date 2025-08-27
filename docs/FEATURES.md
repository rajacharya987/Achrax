Achrax OS — Features
====================

- Kernel AI agent (skeleton)
  - Netlink IPC, root-gated, rate-limited
  - kmsg dumper hook (future summaries)

- Command interface
  - CLI `achraxctl` sends natural-language text
  - Daemon parses via regex and allowlist; deny/ask hooks ready

- Firmware & BIOS control
  - Backup EFI variables; safe firmware wrapper (dry-run unless forced)
  - Uses `fwupdtool`/`flashrom` if available

- Failsafe & rollback
  - Btrfs snapshot create; GRUB snapshot entries generator
  - Rollback flow placeholder with warnings

- Hardware control
  - WiFi/Bluetooth/Camera toggles (rfkill/sysfs)
  - CPU governor across cores
  - NVIDIA/AMD GPU power limits
  - Fan PWM where hwmon exposes pwm controls

- Security
  - Systemd sandboxing (caps dropped, syscall/address-family filters)
  - AppArmor profile for daemon

- Packaging & ISO
  - Arch PKGBUILD; GitHub CI; ArchISO profile for live media
