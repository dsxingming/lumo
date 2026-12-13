#!/bin/bash
set -u
pkill -f 'qemu-system-x86_64' 2>/dev/null
sleep 1
rm -f /tmp/lumo-mon.sock /tmp/lumo-serial.sock
ISO=/opt/lumo/buildroot/output/images/lumo.iso

qemu-system-x86_64 -m 512 -smp 2 -machine q35 -cpu qemu64 \
	-cdrom "$ISO" -boot d -vga std -display none \
	-serial unix:/tmp/lumo-serial.sock,server,nowait \
	-monitor unix:/tmp/lumo-mon.sock,server,nowait \
	-no-reboot >/dev/null 2>&1 &
for _ in $(seq 1 30); do [ -S /tmp/lumo-mon.sock ] && break; sleep 1; done

sleep 8
printf 'screendump %s.ppm\n' /opt/lumo/shots/menu | timeout 10 socat - UNIX-CONNECT:/tmp/lumo-mon.sock >/dev/null 2>&1
sleep 1
convert /opt/lumo/shots/menu.ppm /opt/lumo/shots/menu.png 2>/dev/null && echo "menu shot ok"

sleep 60
printf 'screendump %s.ppm\n' /opt/lumo/shots/desk_ok | timeout 10 socat - UNIX-CONNECT:/tmp/lumo-mon.sock >/dev/null 2>&1
sleep 1
convert /opt/lumo/shots/desk_ok.ppm /opt/lumo/shots/desk_ok.png 2>/dev/null && echo "desktop shot ok"

echo "=== desktop running? ==="
python3 /opt/lumo/serial_cmd.py "ps ax | grep -c 'usr/bin/sway'; cat /run/lumo-session-tries 2>/dev/null" 4
