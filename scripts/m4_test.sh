#!/bin/bash
set -u
shot() {
	printf 'screendump %s.ppm\n' "$1" | timeout 10 socat - UNIX-CONNECT:/tmp/lumo-mon.sock >/dev/null 2>&1
	sleep 1
	convert "$1.ppm" "$1.png" 2>/dev/null && echo "shot: $1.png"
}
bash /opt/lumo/qemu_run.sh /opt/lumo/buildroot/output/images/lumo.iso qemu64
echo "booting..."
sleep 50

echo "=== identity ==="
python3 /opt/lumo/serial_cmd.py "hostname; uname -a; free -m; ls /usr/bin | grep -E 'sway|foot|fuzzel'" 4

echo "=== desktop shot ==="
shot /opt/lumo/shots/m4_desktop

SOCK='export XDG_RUNTIME_DIR=/run/user/0; export SWAYSOCK=$(ls /run/user/0/sway-ipc.* 2>/dev/null | head -1);'
echo "=== launch fuzzel ==="
python3 /opt/lumo/serial_cmd.py "$SOCK swaymsg exec fuzzel" 4
sleep 8
shot /opt/lumo/shots/m4_fuzzel

echo "=== sway errors? ==="
python3 /opt/lumo/serial_cmd.py "grep -iE 'error' /var/log/sway.log | tail -8" 4
