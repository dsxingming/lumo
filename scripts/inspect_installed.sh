#!/bin/bash
set -u
ISO=/opt/lumo/buildroot/output/images/lumo.iso
pkill -f 'qemu-system-x86_64' 2>/dev/null
sleep 1
rm -f /tmp/lumo-mon.sock /tmp/lumo-serial.sock

qemu-system-x86_64 -m 512 -smp 2 -machine q35 -cpu qemu64 \
	-cdrom "$ISO" \
	-drive file=/opt/lumo/testdisk.img,format=raw,if=virtio,cache=writeback \
	-boot d -vga std -display none \
	-serial unix:/tmp/lumo-serial.sock,server,nowait \
	-monitor unix:/tmp/lumo-mon.sock,server,nowait \
	-no-reboot >/dev/null 2>&1 &
for _ in $(seq 1 30); do [ -S /tmp/lumo-serial.sock ] && break; sleep 1; done
sleep 50

echo "=== mount installed root and inspect ==="
python3 /opt/lumo/serial_cmd.py "mkdir -p /mnt/t; mount /dev/vda3 /mnt/t 2>&1; echo MOUNT_RC=\$?; ls -la /mnt/t/boot/ | head" 5
echo "=== grub.cfg on disk ==="
python3 /opt/lumo/serial_cmd.py "cat /mnt/t/boot/grub/grub.cfg 2>/dev/null | head -20" 4
echo "=== uuids ==="
python3 /opt/lumo/serial_cmd.py "blkid /dev/vda2 /dev/vda3" 4
echo "=== kernel on disk ==="
python3 /opt/lumo/serial_cmd.py "ls -la /mnt/t/boot/vmlinuz; md5sum /mnt/t/boot/vmlinuz /boot/vmlinuz" 5
echo "=== fstab ==="
python3 /opt/lumo/serial_cmd.py "cat /mnt/t/etc/fstab" 4
