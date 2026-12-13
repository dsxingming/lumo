#!/bin/bash
# boot the ISO in QEMU and leave it running with an interactive serial socket
set -u
ISO="${1:-/opt/lumo/buildroot/output/images/lumo.iso}"
CPU="${2:-qemu64}"
SHOT=/opt/lumo/shots
mkdir -p "$SHOT"
pkill -f 'qemu-system-x86_64.*lumo.iso' 2>/dev/null
sleep 1
rm -f /tmp/lumo-mon.sock /tmp/lumo-serial.sock

qemu-system-x86_64 \
	-m 512 -smp 2 -machine q35 -cpu "$CPU" \
	-cdrom "$ISO" -boot d \
	-vga std -display none \
	-serial unix:/tmp/lumo-serial.sock,server,nowait \
	-monitor unix:/tmp/lumo-mon.sock,server,nowait \
	-no-reboot >/dev/null 2>&1 &

for _ in $(seq 1 30); do
	[ -S /tmp/lumo-mon.sock ] && [ -S /tmp/lumo-serial.sock ] && break
	sleep 1
done
echo "qemu started (cpu=$CPU)"
