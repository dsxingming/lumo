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
		sleep 0.45
	done
}
bash /opt/lumo/qemu_run.sh /opt/lumo/buildroot/output/images/lumo.iso qemu64
echo "booting..."; sleep 50
SOCK='export XDG_RUNTIME_DIR=/run/user/0; export SWAYSOCK=$(ls /run/user/0/sway-ipc.* 2>/dev/null | head -1);'
python3 /opt/lumo/serial_cmd.py "$SOCK swaymsg exec foot" 3
sleep 12

echo "=== type n i h a o ==="
key n i h a o
sleep 2
shot /opt/lumo/shots/ime5_preedit

echo "=== space ==="
key spc
sleep 1
shot /opt/lumo/shots/ime5_commit

echo "=== type zhognguo ==="
key z h o n g g u o
sleep 1
shot /opt/lumo/shots/ime5_p2
key spc
sleep 1
shot /opt/lumo/shots/ime5_commit2

echo "=== log ==="
python3 /opt/lumo/serial_cmd.py "tail -6 /var/log/sway.log" 4
