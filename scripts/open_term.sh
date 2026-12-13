#!/bin/bash
set -u
shot() {
	printf 'screendump %s.ppm\n' "$1" | timeout 10 socat - UNIX-CONNECT:/tmp/lumo-mon.sock >/dev/null 2>&1
	sleep 1
	convert "$1.ppm" "$1.png" 2>/dev/null && echo "shot: $1.png"
}
echo "=== runtime dir ==="
python3 /opt/lumo/serial_cmd.py "ls -la /run/user/0/" 3
echo "=== open foot ==="
python3 /opt/lumo/serial_cmd.py "export XDG_RUNTIME_DIR=/run/user/0; export SWAYSOCK=\$(ls /run/user/0/sway-ipc.* 2>/dev/null | head -1); echo SOCK=\$SWAYSOCK; swaymsg exec foot; echo rc=\$?" 4
sleep 10
shot /opt/lumo/shots/term1
echo "=== processes ==="
python3 /opt/lumo/serial_cmd.py "ps ax | grep -E 'sway|foot|wayland' | grep -v grep" 3
