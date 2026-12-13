#!/bin/bash
# full desktop validation: boot, screenshot, open a terminal via swaymsg, screenshot
set -u

shot() {
	local out="$1"
	printf 'screendump %s.ppm\n' "$out" | timeout 10 socat - UNIX-CONNECT:/tmp/lumo-mon.sock >/dev/null 2>&1
	sleep 1
	convert "$out.ppm" "$out.png" 2>/dev/null && echo "shot: $out.png"
}

bash /opt/lumo/qemu_run.sh /opt/lumo/buildroot/output/images/lumo.iso qemu64
echo "booting..."
sleep 50

echo "=== screenshot 1: desktop ==="
shot /opt/lumo/shots/desk1

echo "=== open terminal ==="
python3 /opt/lumo/serial_cmd.py "export XDG_RUNTIME_DIR=/run/user/0 WAYLAND_DISPLAY=wayland-1; swaymsg exec foot" 3 || true
sleep 8

echo "=== screenshot 2: terminal open ==="
shot /opt/lumo/shots/desk2

echo "=== sway log ==="
python3 /opt/lumo/serial_cmd.py "tail -25 /var/log/sway.log" 4 || true

echo "=== memory ==="
python3 /opt/lumo/serial_cmd.py "free -m; echo ---; ps aux | sort -k6 -n | tail -6" 4 || true
