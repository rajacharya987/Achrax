Achrax OS — Architecture
=======================

Overview
--------
This document explains the runtime architecture and control flow of Achrax OS.

Flowchart
---------
```mermaid
flowchart TD
  UI["User CLI (achraxctl)"] --> NL["Netlink (root-gated)"]
  NL --> KMOD["Kernel Module (achrax_core)"]
  KMOD -->|ack/heartbeat| NL
  NL --> DAEMON["Daemon (achraxd)"]
  DAEMON --> PLAN["Planner + Safety (allow/deny/ask)"]
  PLAN -->|approved| HELPERS["Userspace Helpers (bash)"]
  PLAN -->|denied| LOG{Logs}
  HELPERS --> SYSFS["sysfs/rfkill/cpufreq/fwupd/flashrom"]
  HELPERS --> FS["Btrfs Snapshots"]
  HELPERS --> BIOS["EFI Variables (backup)"]
  DAEMON --> OBS["Observability: JSON logs + metrics"]
  KMOD --> KLOG["kmsg (rate-limited)"]
```

Modules
-------
- Kernel: `achrax_core` netlink IPC, kmsg dumper, root-only gate, rate limits
- Daemon: planner/safety, helper orchestration, structured logging and metrics
- Helpers: safe wrappers for rfkill, CPU governor, GPU power, snapshots, firmware
- Boot: GRUB entries and snapshot generation

Data paths
----------
- Logs: `logs/ai_actions.jsonl` (JSONL), `logs/metrics.json`
- Config: `config/devices.yaml`, `config/network.ini`, `config/firewall.rules`
- Boot: `boot/grub.cfg`, `boot/bios_backup*.tar`
