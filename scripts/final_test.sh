#!/bin/bash
set -u
bash /opt/lumo/fast_regen.sh 2>&1 | tail -6
shot() {
	printf 'screendump %s.ppm\n' "$1" | timeout 10 socat - UNIX-CONNECT:/tmp/lumo-mon.sock >/dev/null 2>&1
	sleep 1
	convert "$1.ppm" "$1.png" 2>/dev/null && echo "shot: $1.png"
}
bash /opt/lumo/qemu_run.sh /opt/lumo/buildroot/output/images/lumo.iso qemu64
sleep 50
echo "=== identity ==="
python3 /opt/lumo/serial_cmd.py "hostname; cat /etc/hostname; free -m | head -2" 4
SOCK='export XDG_RUNTIME_DIR=/run/user/0; export SWAYSOCK=$(ls /run/user/0/sway-ipc.* 2>/dev/null | head -1);'
python3 /opt/lumo/serial_cmd.py "$SOCK swaymsg exec fuzzel" 3
sleep 7
shot /opt/lumo/shots/final_fuzzel
python3 /opt/lumo/serial_cmd.py "$SOCK swaymsg exec \"foot -e sh -c 'echo 中文输入输出演示; echo; ls /usr/share/applications; sleep 300'\"" 4
sleep 9
shot /opt/lumo/shots/final_desk
echo "=== errors ==="
python3 /opt/lumo/serial_cmd.py "grep -iE 'error|syntax' /var/log/sway.log | tail -6" 4
