Achrax OS — Technical Documentation
==================================

Overview
--------
Achrax is a Linux-based OS distribution with a kernel-resident AI module and a userspace daemon. It provides AI-driven control over firmware, hardware, and system configuration with a failsafe rollback design.

Components
----------
- Kernel module `achrax_core.ko`: netlink IPC, heartbeat monitor, log ingestion hooks (planned)
- Kernel helpers: `hardware_control.c`, `bios_iface.c`
- Userspace daemon `achraxd`: receives kernel events and orchestrates actions
- CLI `achraxctl`: sends commands to kernel/daemon
- Config: device defaults, firewall, network
- Boot: GRUB configuration with recovery entry

Build & Load
------------
- Build module: `make -C kernel/`
- Load: `sudo insmod achrax_core.ko`
- Unload: `sudo rmmod achrax_core`

Runtime
-------
- Start daemon: `./user/achraxd`
- Send command: `./user/achraxctl "disable wifi"`

Security & Failsafe
-------------------
- Immutable kernel base (target): mount and package policies
- Filesystem snapshots: Btrfs backend with rollback points at `/achrax/snapshots`
- Recovery boot: GRUB recovery entry
- Firmware: interact via `fwupd`, `flashrom`, `efivarfs` (userspace tools)

Roadmap
-------
1. Kernel: log monitor, minimal policy engine
2. Userspace: planner/validator stubs
3. Firmware bridge userspace helpers
4. Tiny LLM integration (userspace first, kernel fallback only for critical summaries)
5. Hardware manager and policy-driven changes
6. Voice input

