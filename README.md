Achrax OS
=========

AI-Powered Linux Kernel with Full-System Customization

Overview
--------

Achrax OS is a Linux distribution that integrates a kernel-resident AI module with deep system control. Unlike standard Linux, Achrax provides:

- Kernel-embedded AI agent for real-time monitoring and system modifications.
- Full BIOS/UEFI access via Linux firmware subsystems.
- Natural language command interface for system control.
- Failsafe design with snapshots, recovery boot, and rollback.
- Offline-first AI engine, running fully local.

Achrax behaves like a self-aware system manager — securing, repairing, and modifying the system under user instruction.

Architecture
------------

User Interface (CLI + Voice)
Achrax Daemon (userspace)
- NLP Parser
- Task Planner
- Safety Validator
- Communicates with Kernel
Achrax Kernel Module
- AI Core (LLM Inference)
- System Monitor
- Hardware Control Layer
- BIOS/UEFI Access Layer
Linux Kernel (LTS base)
Bootloader: GRUB2
Hardware + Firmware

Key Features
------------

- Kernel AI Agent
  - Implemented as a Linux kernel module (achrax_core.ko).
  - Monitors processes, syscalls, kernel logs.
  - Executes modifications safely via syscall wrappers.

- Firmware & BIOS Control
  - Uses Linux fwupd + flashrom + efivarfs.
  - Can backup, modify, or restore BIOS settings.
  - Supports AI-driven firmware patching with rollback.

- Command Interface
  - Shortcut: Ctrl+Win+A or via CLI: achraxctl "disable wifi".
  - AI parses commands → sends structured task → kernel executes.

- Failsafe & Security
  - Base kernel immutable (read-only).
  - Btrfs/ZFS snapshots allow rollback of system state.
  - BIOS/bootloader snapshots stored in /achrax/boot/.
  - Emergency recovery environment (GRUB option).

- Hardware Control
  - AI can adjust CPU/GPU power limits via cpufreq, nvidia-smi, amdgpu.
  - Enable/disable devices with sysfs (/sys/class/net/wlan0/disable).
  - Fan curve & thermal tuning through hwmon sensors.
  - Flash BIOS updates via fwupd.

- AI Model
  - Tiny Transformer (TinyLlama / Phi / Mistral-small).
  - Runs in kernel-space with userland fallback.
  - Trained on system logs + configs.
  - No cloud needed.

Project Layout
--------------

achrax/
 kernel/
  achrax_core.ko
  hardware_control.c
  bios_iface.c
 user/
  achraxd
  achraxctl
  voice_input.py
 config/
  devices.yaml
  firewall.rules
  network.ini
 boot/
  bios_backup.img
  grub.cfg
 docs/
  README.md

Development Roadmap
-------------------

| Phase | Goals |
| ----- | ----- |
| 1 | Kernel module (achrax_core.ko) with log monitoring. |
| 2 | Achrax daemon (achraxd) + CLI (achraxctl). |
| 3 | BIOS/UEFI interface with fwupd + flashrom. |
| 4 | AI integration (TinyLLM running in kernel). |
| 5 | Hardware manager (CPU/GPU/Devices). |
| 6 | Voice interface + real-time AI monitoring. |

Installation
------------

1. Build kernel module:

       make -C kernel/
       sudo insmod achrax_core.ko

2. Start Achrax daemon:

       sudo systemctl enable achraxd
       sudo systemctl start achraxd

3. Run a command:

       achraxctl "rename system to Shadow-Blade"

License
-------

Apache-2.0 (provisional). See LICENSE when added.



