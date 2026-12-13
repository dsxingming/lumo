#!/bin/bash
set -u
pkill -f 'qemu-system-x86_64' 2>/dev/null
sleep 1
rm -f /opt/lumo/shots/ser.log
qemu-system-x86_64 -m 512 -smp 2 -machine q35 -cpu qemu64 \
	-drive file=/opt/lumo/testdisk.img,format=raw,if=virtio,cache=writeback \
	-boot c -vga std -display none \
	-serial file:/opt/lumo/shots/ser.log \
	-monitor unix:/tmp/lumo-mon.sock,server,nowait \
	-no-reboot >/dev/null 2>&1 &
sleep 45
echo "=== serial log size: $(stat -c %s /opt/lumo/shots/ser.log 2>/dev/null) ==="
cat /opt/lumo/shots/ser.log 2>/dev/null | tail -40
echo "=== qemu state ==="
pgrep -f qemu-system >/dev/null && echo ALIVE || echo DEAD
