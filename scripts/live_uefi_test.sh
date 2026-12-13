#!/bin/bash
set -u
echo "########## 1) UEFI boot of the LIVE ISO ##########"
pkill -f 'qemu-system-x86_64' 2>/dev/null
sleep 1
rm -f /tmp/lumo-mon.sock /opt/lumo/shots/live-uefi.log
OVMF=$(ls /usr/share/ovmf/OVMF.fd /usr/share/OVMF/OVMF_CODE.fd 2>/dev/null | head -1)

qemu-system-x86_64 -m 512 -smp 2 -machine q35 -cpu qemu64 \
	-cdrom /opt/lumo/buildroot/output/images/lumo.iso \
	-bios "$OVMF" -boot d -vga std -display none \
	-serial file:/opt/lumo/shots/live-uefi.log \
	-monitor unix:/tmp/lumo-mon.sock,server,nowait \
	-no-reboot >/dev/null 2>&1 &
sleep 55
printf 'screendump %s.ppm\n' /opt/lumo/shots/live_uefi | timeout 10 socat - UNIX-CONNECT:/tmp/lumo-mon.sock >/dev/null 2>&1
sleep 1
convert /opt/lumo/shots/live_uefi.ppm /opt/lumo/shots/live_uefi.png 2>/dev/null && echo "live uefi shot saved"
echo "--- live uefi serial ---"
tail -6 /opt/lumo/shots/live-uefi.log 2>/dev/null
pkill -f 'qemu-system-x86_64' 2>/dev/null
