#!/bin/bash
# boot the installed system from the virtual disk (no ISO attached)
set -u
IMG=/opt/lumo/testdisk.img
SHOT=/opt/lumo/shots
mkdir -p "$SHOT"
pkill -f 'qemu-system-x86_64' 2>/dev/null
sleep 1
rm -f /tmp/lumo-mon.sock /tmp/lumo-serial.sock

qemu-system-x86_64 -m 512 -smp 2 -machine q35 -cpu qemu64 \
	-drive file="$IMG",format=raw,if=virtio,cache=writeback \
	-boot c -vga std -display none \
	-serial unix:/tmp/lumo-serial.sock,server,nowait \
	-monitor unix:/tmp/lumo-mon.sock,server,nowait \
	-no-reboot >/dev/null 2>&1 &
for _ in $(seq 1 30); do [ -S /tmp/lumo-mon.sock ] && break; sleep 1; done

echo "booting installed system (BIOS mode)..."
sleep 55

printf 'screendump %s.ppm\n' "$SHOT/installed" | timeout 10 socat - UNIX-CONNECT:/tmp/lumo-mon.sock >/dev/null 2>&1
sleep 2
[ -f "$SHOT/installed.ppm" ] && convert "$SHOT/installed.ppm" "$SHOT/installed.png" && echo "shot: installed.png"

echo "=== guest says ==="
python3 /opt/lumo/serial_cmd.py "hostname; cat /etc/fstab | head -4; mount | grep ' / '" 5
echo "=== desktop running? ==="
python3 /opt/lumo/serial_cmd.py "ps ax | grep -E 'sway|foot' | grep -v grep | head -3; free -m | head -2" 4
