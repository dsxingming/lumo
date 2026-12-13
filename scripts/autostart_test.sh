#!/bin/bash
set -u
shot() {
	printf 'screendump %s.ppm\n' "$1" | timeout 10 socat - UNIX-CONNECT:/tmp/lumo-mon.sock >/dev/null 2>&1
	sleep 1
	convert "$1.ppm" "$1.png" 2>/dev/null && echo "shot: $1.png"
}
bash /opt/lumo/qemu_run.sh /opt/lumo/buildroot/output/images/lumo.iso qemu64
echo "waiting through the 30s menu timeout + boot..."
sleep 20
shot /opt/lumo/shots/menu_wait          # should still be at the GRUB menu
sleep 45
shot /opt/lumo/shots/autostart_installer # should be the installer now
echo "=== what is running ==="
python3 /opt/lumo/serial_cmd.py "ps ax | grep -E 'lumo-install|sway' | grep -v grep | head -4" 4
