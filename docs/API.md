# Achrax API / IPC Specification

## Netlink Channel (Kernel <-> Daemon)
- Family: 31 (prototype)
- Messages: UTF-8 text payloads
- Security: kernel ignores non-root senders; daemon runs as service

### Message Examples
- "achraxd:ready" (daemon announces readiness)
- "disable wifi" (user command routed to daemon)

## CLI (`achraxctl`)
- Usage: `achraxctl "<command>"`
- Sends raw text over netlink

## Allowlisted Commands (MVP)
- enable/disable wifi
- enable/disable bluetooth
- enable/disable camera
- rename system to <name>
- set cpu governor to <performance|powersave|schedutil>
- set nvidia power to <N>W
- set amd power to <N>W
- set fan to <N>%
- create snapshot [name]
- rollback snapshot <name>
- bios backup [path]
- firmware update <image> (wrapped by safety checks)

## Observability
- JSON lines log at `logs/ai_actions.jsonl`
- Metrics at `logs/metrics.json`

