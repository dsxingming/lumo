#!/bin/bash
echo "=== install log (tail) ==="
python3 /opt/lumo/serial_cmd.py "tail -20 /tmp/inst.log 2>/dev/null" 5
echo
echo "=== is it still running? ==="
python3 /opt/lumo/serial_cmd.py "ps ax | grep -c 'lumo-install'" 3
echo
echo "=== target disk layout ==="
python3 /opt/lumo/serial_cmd.py "sgdisk -p /dev/vda 2>&1 | tail -10; echo ---; ls /mnt/lumo-target 2>/dev/null | head" 5
