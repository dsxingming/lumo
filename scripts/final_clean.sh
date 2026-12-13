#!/bin/bash
set -u
bash /opt/lumo/fast_regen.sh 2>&1 | tail -5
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
sleep 10
key e c h o spc
sleep 1
shot /opt/lumo/shots/final_desktop
echo "=== memory + identity ==="
python3 /opt/lumo/serial_cmd.py "hostname; free -m | head -2; ps ax | grep -cE 'sway|foot|fuzzel'" 4
echo "=== IME not running (expected) ==="
python3 /opt/lumo/serial_cmd.py "ps ax | grep wlpinyin | grep -v grep || echo 'wlpinyin not started (ok)'" 3
