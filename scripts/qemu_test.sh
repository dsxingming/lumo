#!/bin/bash
# boot the Lumo ISO in QEMU with 512MB, capture serial + screenshot
set -u
ISO="${1:-/opt/lumo/buildroot/output/images/lumo.iso}"
WAIT="${2:-40}"
CPU="${3:-qemu64}"
SHOT=/opt/lumo/shots
mkdir -p "$SHOT"
rm -f "$SHOT/serial.log" "$SHOT/screen.ppm" "$SHOT/screen.png"
pkill -f 'qemu-system-x86_64.*lumo.iso' 2>/dev/null
sleep 1
rm -f /tmp/lumo-mon.sock

qemu-system-x86_64 \
	-m 512 -smp 2 -machine q35 -cpu "$CPU" \
	-cdrom "$ISO" -boot d \
	-vga std -display none \
	-serial file:"$SHOT/serial.log" \
	-monitor unix:/tmp/lumo-mon.sock,server,nowait \
	-no-reboot &

for _ in $(seq 1 20); do
	[ -S /tmp/lumo-mon.sock ] && break
	sleep 1
done

echo "cpu=$CPU  waiting ${WAIT}s..."
sleep "$WAIT"

if pgrep -f 'qemu-system-x86_64.*lumo.iso' >/dev/null; then
	echo "qemu: ALIVE"
	printf 'screendump %s\n' "$SHOT/screen.ppm" | timeout 10 socat - UNIX-CONNECT:/tmp/lumo-mon.sock >/dev/null 2>&1
	sleep 2
	[ -f "$SHOT/screen.ppm" ] && convert "$SHOT/screen.ppm" "$SHOT/screen.png" 2>/dev/null && echo "shot: screen.png"
else
	echo "qemu: DEAD"
fi

echo "===== SERIAL ====="
tail -45 "$SHOT/serial.log" 2>/dev/null
echo "===== END ====="
pkill -f 'qemu-system-x86_64.*lumo.iso' 2>/dev/null
exit 0
