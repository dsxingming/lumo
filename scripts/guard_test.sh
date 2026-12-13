#!/bin/bash
set -u
# verify: with a failing vmwgfx, the crash guard should print a message that
# is visible on the text console (tty1) and land in a shell.
pkill -f 'qemu-system-x86_64' 2>/dev/null
sleep 1
rm -f /tmp/lumo-mon.sock /tmp/lumo-serial.sock
ISO=/opt/lumo/buildroot/output/images/lumo.iso
qemu-system-x86_64 -m 1024 -smp 1 -machine q35 -cpu qemu64 \
	-cdrom "$ISO" -boot d -vga vmware -display none \
	-serial unix:/tmp/lumo-serial.sock,server,nowait \
	-monitor unix:/tmp/lumo-mon.sock,server,nowait \
	-no-reboot >/dev/null 2>&1 &
for _ in $(seq 1 30); do [ -S /tmp/lumo-mon.sock ] && break; sleep 1; done
sleep 75
printf 'screendump %s.ppm\n' /opt/lumo/shots/guard | timeout 10 socat - UNIX-CONNECT:/tmp/lumo-mon.sock >/dev/null 2>&1
sleep 1
convert /opt/lumo/shots/guard.ppm /opt/lumo/shots/guard.png 2>/dev/null && echo "shot ok"
echo "=== tries counter ==="
python3 /opt/lumo/serial_cmd.py "cat /run/lumo-session-tries 2>/dev/null; ps ax | grep -c '\[sway\]'" 4
