#!/bin/bash
# install Lumo OS onto a virtual disk, then try to boot from it
set -u
IMG=/opt/lumo/testdisk.img
ISO=/opt/lumo/buildroot/output/images/lumo.iso
SHOT=/opt/lumo/shots
mkdir -p "$SHOT"

pkill -f 'qemu-system-x86_64' 2>/dev/null
sleep 1
rm -f /tmp/lumo-mon.sock /tmp/lumo-serial.sock
rm -f "$IMG"
qemu-img create -f raw "$IMG" 4G >/dev/null
echo "created 4G test disk"

qemu-system-x86_64 \
	-m 512 -smp 2 -machine q35 -cpu qemu64 \
	-cdrom "$ISO" -drive file="$IMG",format=raw,if=virtio,cache=writeback \
	-boot d -vga std -display none \
	-serial unix:/tmp/lumo-serial.sock,server,nowait \
	-monitor unix:/tmp/lumo-mon.sock,server,nowait \
	-no-reboot >/dev/null 2>&1 &
for _ in $(seq 1 30); do
	[ -S /tmp/lumo-serial.sock ] && [ -S /tmp/lumo-mon.sock ] && break
	sleep 1
done

echo "booting live system..."
sleep 50

echo "=== disks seen by the live system ==="
python3 /opt/lumo/serial_cmd.py "lsblk 2>/dev/null | head -10; echo ---; cat /proc/partitions | head" 4

echo "=== starting unattended install ==="
python3 /opt/lumo/serial_cmd.py "setsid lumo-install --auto /dev/vda > /tmp/inst.log 2>&1 < /dev/null &" 2

for i in $(seq 1 16); do
	sleep 20
	out=$(python3 /opt/lumo/serial_cmd.py "tail -3 /tmp/inst.log 2>/dev/null" 3)
	echo "--- poll $i ---"
	echo "$out" | tail -3
	case "$out" in
	*"install ok"*) echo "INSTALL-OK"; break ;;
	*"returned non-zero"*|*"No space"*|*"error"*) echo "INSTALL-FAILED"; break ;;
	esac
done

echo "=== install log tail ==="
python3 /opt/lumo/serial_cmd.py "tail -15 /tmp/inst.log 2>/dev/null" 4

echo "=== partition layout on the target ==="
python3 /opt/lumo/serial_cmd.py "sgdisk -p /dev/vda 2>&1 | tail -8" 4
