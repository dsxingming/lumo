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
		sleep 1
	done
}
# the installer is already showing its language menu
key Down
sleep 1
shot /opt/lumo/shots/step1
key Return
sleep 4
shot /opt/lumo/shots/inst_zh_welcome2
key Return
sleep 3
shot /opt/lumo/shots/inst_zh_disk2
