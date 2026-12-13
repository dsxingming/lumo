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
		sleep 0.4
	done
}
bash /opt/lumo/qemu_run.sh /opt/lumo/buildroot/output/images/lumo.iso qemu64
echo "booting..."; sleep 50

SOCK='export XDG_RUNTIME_DIR=/run/user/0; export SWAYSOCK=$(ls /run/user/0/sway-ipc.* 2>/dev/null | head -1);'
python3 /opt/lumo/serial_cmd.py "$SOCK swaymsg exec foot" 3
sleep 12

echo "=== type nihao (no toggle) ==="
key n i h a o
sleep 2
shot /opt/lumo/shots/ime4_preedit

echo "=== space ==="
key spc
sleep 2
shot /opt/lumo/shots/ime4_commit

echo "=== log ==="
python3 /opt/lumo/serial_cmd.py "tail -14 /var/log/sway.log" 5
