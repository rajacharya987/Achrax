import re

def test_patterns_examples():
    patterns = [
        (re.compile(r"^rename\s+system\s+to\s+(.+)$", re.I), "set_hostname.sh"),
        (re.compile(r"^set\s*cpu\s*governor\s*to\s*(performance|powersave|schedutil)$", re.I), "cpu_governor.sh"),
        (re.compile(r"^set\s+nvidia\s+power\s+to\s+(\d+)[wW]$", re.I), "gpu_nvidia_power.sh"),
        (re.compile(r"^set\s+amd\s+power\s+to\s+(\d+)[wW]$", re.I), "gpu_amd_power.sh"),
        (re.compile(r"^(enable|disable)\s+bluetooth$", re.I), "rfkill_bt.sh"),
        (re.compile(r"^(enable|disable)\s+camera$", re.I), "camera_toggle.sh"),
        (re.compile(r"^set\s+fan\s+to\s+(\d+)%$", re.I), "fan_pwm.sh"),
    ]
    samples = {
        "rename system to Shadow": "set_hostname.sh",
        "set cpu governor to performance": "cpu_governor.sh",
        "set nvidia power to 120W": "gpu_nvidia_power.sh",
        "set amd power to 65w": "gpu_amd_power.sh",
        "enable bluetooth": "rfkill_bt.sh",
        "disable camera": "camera_toggle.sh",
        "set fan to 80%": "fan_pwm.sh",
    }
    for text, expected in samples.items():
        matched = None
        for pat, helper in patterns:
            if pat.match(text):
                matched = helper
                break
        assert matched == expected

