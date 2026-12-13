#!/bin/bash
set -u
pkill -f 'qemu-system-x86_64' 2>/dev/null
sleep 1
rm -f /tmp/lumo-mon.sock /tmp/lumo-serial.sock
ISO=/opt/lumo/buildroot/output/images/lumo.iso

qemu-system-x86_64 -m 1024 -smp 1 -machine q35 -cpu qemu64 \
	-cdrom "$ISO" -boot d -vga vmware -display none \
	-serial unix:/tmp/lumo-serial.sock,server,nowait \
	-monitor unix:/tmp/lumo-mon.sock,server,nowait \
	-no-reboot >/dev/null 2>&1 &
for _ in $(seq 1 30); do [ -S /tmp/lumo-serial.sock ] && break; sleep 1; done
sleep 55

echo "=== DRM devices ==="
python3 /opt/lumo/serial_cmd.py "ls -la /dev/dri/ 2>&1; echo ---; dmesg 2>/dev/null | grep -iE 'vmwgfx|drm|fb0' | tail -8" 5
echo "=== sway process / log ==="
python3 /opt/lumo/serial_cmd.py "ps ax | grep -E 'sway' | grep -v grep | head -3; echo ---; tail -12 /var/log/sway.log 2>/dev/null" 5
echo "=== screenshot ==="
printf 'screendump %s.ppm\n' /opt/lumo/shots/vmware | timeout 10 socat - UNIX-CONNECT:/tmp/lumo-mon.sock >/dev/null 2>&1
sleep 1
convert /opt/lumo/shots/vmware.ppm /opt/lumo/shots/vmware.png 2>/dev/null && echo "shot ok"
