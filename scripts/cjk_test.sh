#!/bin/bash
set -u
shot() {
	printf 'screendump %s.ppm\n' "$1" | timeout 10 socat - UNIX-CONNECT:/tmp/lumo-mon.sock >/dev/null 2>&1
	sleep 1
	convert "$1.ppm" "$1.png" 2>/dev/null && echo "shot: $1.png"
}
bash /opt/lumo/qemu_run.sh /opt/lumo/buildroot/output/images/lumo.iso qemu64
echo "booting..."
sleep 50

SOCKCMD='export XDG_RUNTIME_DIR=/run/user/0; export SWAYSOCK=$(ls /run/user/0/sway-ipc.* 2>/dev/null | head -1);'

echo "=== open terminal with chinese text ==="
python3 /opt/lumo/serial_cmd.py "$SOCKCMD swaymsg exec \"foot -e sh -c 'echo 中文渲染测试 Lumo OS; echo; uname -a; echo; free -m; sleep 300'\"" 4
sleep 12
shot /opt/lumo/shots/cjk1
echo "=== open second window (tiling demo) ==="
python3 /opt/lumo/serial_cmd.py "$SOCKCMD swaymsg exec \"foot -e sh -c 'echo 右侧窗口; ls /; sleep 300'\"" 4
sleep 10
shot /opt/lumo/shots/tile1
echo "=== done ==="
