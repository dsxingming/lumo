#!/bin/bash
set -u
shot() {
	printf 'screendump %s.ppm\n' "$1" | timeout 10 socat - UNIX-CONNECT:/tmp/lumo-mon.sock >/dev/null 2>&1
	sleep 1
	convert "$1.ppm" "$1.png" 2>/dev/null && echo "shot: $1.png"
}
key() {
	for k in "$@"; do
		printf 'sendkey %s\n' "$k" | timeout 5 socat - UNIX-CONNECT:/tmp/lumo-mon.sock >/dev/null 2>&1
		sleep 0.6
	done
}
bash /opt/lumo/qemu_run.sh /opt/lumo/buildroot/output/images/lumo.iso qemu64
sleep 50
SOCK='export XDG_RUNTIME_DIR=/run/user/0; export SWAYSOCK=$(ls /run/user/0/sway-ipc.* 2>/dev/null | head -1);'

echo "=== launch installer ==="
python3 /opt/lumo/serial_cmd.py "$SOCK swaymsg exec foot -e /usr/bin/lumo-install" 3
sleep 12
shot /opt/lumo/shots/inst_lang

echo "=== choose Chinese (down + enter) ==="
key Down Return
sleep 4
shot /opt/lumo/shots/inst_zh_welcome

echo "=== proceed to disk selection ==="
key Return
sleep 3
shot /opt/lumo/shots/inst_zh_disk

echo "=== switch to English for comparison ==="
key Escape
sleep 2
