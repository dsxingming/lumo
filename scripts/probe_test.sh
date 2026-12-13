#!/bin/bash
set -u
bash /opt/lumo/fast_regen.sh 2>&1 | tail -4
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
sleep 50
SOCK='export XDG_RUNTIME_DIR=/run/user/0; export SWAYSOCK=$(ls /run/user/0/sway-ipc.* 2>/dev/null | head -1);'
python3 /opt/lumo/serial_cmd.py "$SOCK swaymsg exec foot" 3
sleep 12
key n i
sleep 2
shot /opt/lumo/shots/probe
echo "=== PROBE lines ==="
python3 /opt/lumo/serial_cmd.py "grep PROBE /var/log/sway.log | tail -6" 5
echo "=== last log ==="
python3 /opt/lumo/serial_cmd.py "tail -8 /var/log/sway.log" 4
