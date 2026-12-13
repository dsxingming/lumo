#!/bin/bash
echo "=== kernel cmdline ==="
python3 /opt/lumo/serial_cmd.py "cat /proc/cmdline" 3
echo "=== installer flag ==="
python3 /opt/lumo/serial_cmd.py "ls -la /run/lumo-installer 2>&1; echo RC=\$?" 3
echo "=== sway log tail ==="
python3 /opt/lumo/serial_cmd.py "tail -5 /var/log/sway.log" 3
echo "=== lumo-autostart present ==="
python3 /opt/lumo/serial_cmd.py "ls -la /usr/bin/lumo-autostart; grep -n autostart /etc/sway/config" 3
