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
echo "=== toggle back to chinese ==="
key ctrl
sleep 1
echo "=== type n i h a o ==="
key n i h a o
sleep 2
shot /opt/lumo/shots/ime3_preedit
echo "=== space to pick candidate ==="
key spc
sleep 2
shot /opt/lumo/shots/ime3_commit
echo "=== log tail ==="
python3 /opt/lumo/serial_cmd.py "tail -18 /var/log/sway.log" 5
