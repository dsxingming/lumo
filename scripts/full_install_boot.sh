#!/bin/bash
set -u
bash /opt/lumo/fast_regen.sh 2>&1 | tail -3
bash /opt/lumo/install_test2.sh 2>&1 | tail -6

echo "########## now booting the installed system ##########"
pkill -f 'qemu-system-x86_64' 2>/dev/null
sleep 2
rm -f /tmp/lumo-mon.sock /tmp/lumo-serial.sock

qemu-system-x86_64 -m 512 -smp 2 -machine q35 -cpu qemu64 \
	-drive file=/opt/lumo/testdisk.img,format=raw,if=virtio,cache=writeback \
	-boot c -vga std -display none \
	-serial unix:/tmp/lumo-serial.sock,server,nowait \
	-monitor unix:/tmp/lumo-mon.sock,server,nowait \
	-no-reboot >/dev/null 2>&1 &
for _ in $(seq 1 30); do [ -S /tmp/lumo-mon.sock ] && break; sleep 1; done
sleep 60

printf 'screendump %s.ppm\n' /opt/lumo/shots/inst3 | timeout 10 socat - UNIX-CONNECT:/tmp/lumo-mon.sock >/dev/null 2>&1
sleep 1
convert /opt/lumo/shots/inst3.ppm /opt/lumo/shots/inst3.png 2>/dev/null && echo "shot saved"

echo "=== installed system: console output ==="
python3 /opt/lumo/serial_cmd.py "" 4
echo "=== shell probe ==="
python3 /opt/lumo/serial_cmd.py "hostname; uname -r; mount | head -3" 5
