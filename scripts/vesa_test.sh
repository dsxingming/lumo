#!/bin/bash
# Boot the live kernel directly with a forced VESA framebuffer, emulating a
# VM whose native GPU driver is unavailable. If vesafb appears, simpledrm can
# expose it as a KMS device and sway can start.
set -u
pkill -f 'qemu-system-x86_64' 2>/dev/null
sleep 1
rm -f /tmp/lumo-mon.sock /tmp/lumo-serial.sock
IMG=/opt/lumo/buildroot/output/images

qemu-system-x86_64 -m 1024 -smp 1 -machine q35 -cpu qemu64 \
	-cdrom "$IMG/lumo.iso" \
	-kernel "$IMG/bzImage" -initrd "$IMG/initrd.img" \
	-append "quiet loglevel=3 console=ttyS0,115200 console=tty0 video=vesafb:1024x768-32" \
	-boot d -vga vmware -display none \
	-serial unix:/tmp/lumo-serial.sock,server,nowait \
	-monitor unix:/tmp/lumo-mon.sock,server,nowait \
	-no-reboot >/dev/null 2>&1 &
for _ in $(seq 1 30); do [ -S /tmp/lumo-serial.sock ] && break; sleep 1; done
sleep 55

echo "=== framebuffer / DRM ==="
python3 /opt/lumo/serial_cmd.py "ls /dev/fb* /dev/dri 2>&1; echo ---; dmesg | grep -iE 'vesafb|simpledrm|fb0|virtio-gpu' | tail -8" 5
echo "=== sway ==="
python3 /opt/lumo/serial_cmd.py "ps ax | grep -c 'usr/bin/sway'; tail -4 /var/log/sway.log 2>/dev/null" 4
printf 'screendump %s.ppm\n' /opt/lumo/shots/vesa | timeout 10 socat - UNIX-CONNECT:/tmp/lumo-mon.sock >/dev/null 2>&1
sleep 1
convert /opt/lumo/shots/vesa.ppm /opt/lumo/shots/vesa.png 2>/dev/null && echo "shot ok"
