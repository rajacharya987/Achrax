Achrax OS — Policy Engine v1
============================

Decisions
---------
- allow: execute immediately
- deny: block and log
- ask: require explicit user confirmation (future UI)

Inputs
------
- command text
- helper target + args
- context: user, time, device state

Risk scoring (0–100)
--------------------
- Low (0–30): rfkill toggles, CPU governor
- Medium (31–70): GPU power, fan PWM
- High (71–100): firmware update, snapshot rollback

Rules
-----
- If risk <= 30 → allow
- If 31 <= risk <= 70 → allow if in allowlist profile; else ask
- If risk > 70 → ask (or deny without force flag)

MVP
---
- Implement risk map per helper
- For >70 require `--force` or environment flag for firmware
- Persist decisions (future)
