# Install Achrax (Prototype)

## Build kernel module
```
cd /home/dedsec/Downloads/kernel
make
sudo insmod achrax_core.ko
```

## Userspace
```
./user/achraxd &
./user/achraxctl "hello kernel"
```

## Systemd service (optional)
```
sudo cp /home/dedsec/Downloads/kernel/user/achraxd.service /etc/systemd/system/
sudo systemctl daemon-reload
sudo systemctl enable --now achraxd
```

## GRUB placeholder
- Edit `boot/grub.cfg` UUID and paths for your system.

## Notes
- Real BIOS/firmware operations must go through `fwupd`/`flashrom` in userspace.
- Use Btrfs snapshots for rollback during development.

