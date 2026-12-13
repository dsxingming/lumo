#!/bin/bash
set -u
pkill -f 'qemu-system-x86_64' 2>/dev/null
sleep 1
rm -f /tmp/lumo-mon.sock /opt/lumo/shots/uefi.log
OVMF=$(ls /usr/share/ovmf/OVMF.fd /usr/share/OVMF/OVMF_CODE.fd 2>/dev/null | head -1)
echo "OVMF: ${OVMF:-none}"

qemu-system-x86_64 -m 512 -smp 2 -machine q35 -cpu qemu64 \
	-drive file=/opt/lumo/testdisk.img,format=raw,if=virtio,cache=writeback \
	-bios "$OVMF" -boot c -vga std -display none \
	-serial file:/opt/lumo/shots/uefi.log \
	-monitor unix:/tmp/lumo-mon.sock,server,nowait \
	-no-reboot >/dev/null 2>&1 &
sleep 55

printf 'screendump %s.ppm\n' /opt/lumo/shots/uefi | timeout 10 socat - UNIX-CONNECT:/tmp/lumo-mon.sock >/dev/null 2>&1
sleep 1
convert /opt/lumo/shots/uefi.ppm /opt/lumo/shots/uefi.png 2>/dev/null && echo "shot saved"
echo "=== serial ==="
tail -12 /opt/lumo/shots/uefi.log 2>/dev/null
