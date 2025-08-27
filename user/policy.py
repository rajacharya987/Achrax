RISK_MAP = {
    "rfkill_toggle.sh": 10,
    "rfkill_bt.sh": 10,
    "camera_toggle.sh": 20,
    "cpu_governor.sh": 20,
    "gpu_nvidia_power.sh": 50,
    "gpu_amd_power.sh": 50,
    "fan_pwm.sh": 60,
    "snapshot_create.sh": 40,
    "snapshot_rollback.sh": 90,
    "bios_backup.sh": 30,
    "firmware_safe_update.sh": 95,
}


def decide(helper: str) -> tuple[str, int]:
    risk = RISK_MAP.get(helper, 70)
    if risk <= 30:
        return ("allow", risk)
    if risk <= 70:
        return ("allow", risk)
    return ("ask", risk)
