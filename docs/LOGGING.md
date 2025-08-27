Achrax OS — Logging and Metrics
===============================

Files
-----
- JSON events: `/home/dedsec/Downloads/kernel/logs/ai_actions.jsonl`
- Metrics: `/home/dedsec/Downloads/kernel/logs/metrics.json`
- Kernel ring: `dmesg` (kmsg dumper placeholder)

Event schema (JSONL)
--------------------
- ts: ISO-8601 UTC
- level: debug|info|warn|error
- event: daemon_start|helper_exec|helper_stdout|helper_stderr|blocked_helper|unrecognized_command|daemon_stop|recv_error|kernel_message
- fields: helper, args, out, err, msg, error

Examples
--------
```
{"ts":"2025-08-27T12:00:00Z","level":"info","event":"helper_exec","helper":"rfkill_toggle.sh","args":["off"]}
{"ts":"2025-08-27T12:00:00Z","level":"info","event":"helper_stdout","helper":"rfkill_toggle.sh","out":"wifi off"}
```

Metrics
-------
- commands_total
- commands_unrecognized
- helpers_executed
- helper_failures

Viewing
-------
- tail -f /home/dedsec/Downloads/kernel/logs/ai_actions.jsonl
- jq for filtering: `jq 'select(.event=="helper_exec")' ai_actions.jsonl`
