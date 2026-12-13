#!/bin/bash
set -u
SHOT=/opt/lumo/shots
shot() {
	printf 'screendump %s.ppm\n' "$1" | timeout 10 socat - UNIX-CONNECT:/tmp/lumo-mon.sock >/dev/null 2>&1
	sleep 1
	convert "$1.ppm" "$1.png" 2>/dev/null && echo "shot: $1.png"
}
if ! pgrep -f 'qemu-system-x86_64' >/dev/null; then
	echo "qemu not running"
	exit 1
fi
echo "waiting 45s more..."
sleep 45
shot "$SHOT/installed2"
echo "=== serial probe ==="
python3 /opt/lumo/serial_cmd.py "" 3
python3 /opt/lumo/serial_cmd.py "hostname" 3
