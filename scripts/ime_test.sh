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
		sleep 0.35
	done
}
bash /opt/lumo/qemu_run.sh /opt/lumo/buildroot/output/images/lumo.iso qemu64
echo "booting..."
sleep 50

SOCK='export XDG_RUNTIME_DIR=/run/user/0; export SWAYSOCK=$(ls /run/user/0/sway-ipc.* 2>/dev/null | head -1);'
echo "=== is the IME running? ==="
python3 /opt/lumo/serial_cmd.py "ps ax | grep -E 'wlpinyin|lumo-ime' | grep -v grep; echo ---; ls ~/.config/wlpinyin 2>/dev/null | head" 4

echo "=== open a terminal ==="
python3 /opt/lumo/serial_cmd.py "$SOCK swaymsg exec foot" 3
sleep 10

echo "=== toggle to pinyin mode (left control) ==="
key ctrl_l
sleep 1

echo "=== type: n i h a o ==="
key n i h a o
sleep 2
shot /opt/lumo/shots/ime_typing

echo "=== space to commit ==="
key spc
sleep 2
shot /opt/lumo/shots/ime_committed

echo "=== ime log ==="
python3 /opt/lumo/serial_cmd.py "ls -la /root/.config/wlpinyin 2>/dev/null | head -8" 4
