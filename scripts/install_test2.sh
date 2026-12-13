#!/bin/bash
set -u
IMG=/opt/lumo/testdisk.img
ISO=/opt/lumo/buildroot/output/images/lumo.iso
pkill -f 'qemu-system-x86_64' 2>/dev/null
sleep 1
rm -f /tmp/lumo-mon.sock /tmp/lumo-serial.sock "$IMG"
qemu-img create -f raw "$IMG" 4G >/dev/null
echo "disk created"

qemu-system-x86_64 -m 512 -smp 2 -machine q35 -cpu qemu64 \
  -cdrom "$ISO" -drive file="$IMG",format=raw,if=virtio,cache=writeback \
  -boot d -vga std -display none \
  -serial unix:/tmp/lumo-serial.sock,server,nowait \
  -monitor unix:/tmp/lumo-mon.sock,server,nowait \
  -no-reboot >/dev/null 2>&1 &
for i in $(seq 1 30); do [ -S /tmp/lumo-serial.sock ] && break; sleep 1; done
sleep 50
echo "=== start install ==="
python3 /opt/lumo/serial_cmd.py "setsid lumo-install --auto /dev/vda > /tmp/inst.log 2>&1 < /dev/null &" 2
for i in $(seq 1 40); do
  sleep 15
  out=$(python3 /opt/lumo/serial_cmd.py "tail -2 /tmp/inst.log 2>/dev/null" 3)
  case "$out" in
    *"install ok"*) echo "RESULT: INSTALL-OK"; break ;;
    *"install failed"*) echo "RESULT: INSTALL-FAILED"; break ;;
  esac
  if [ $i -eq 40 ]; then echo "RESULT: TIMEOUT"; fi
done
echo "=== install log ==="
python3 /opt/lumo/serial_cmd.py "tail -12 /tmp/inst.log 2>/dev/null" 4
echo "=== grub log ==="
python3 /opt/lumo/serial_cmd.py "grep -E 'efi_ok|bios_ok|error|Error' /tmp/lumo-install.log 2>/dev/null | tail -8" 4