#!/bin/bash
echo "=== search whole sway log for activation ==="
python3 /opt/lumo/serial_cmd.py "grep -c ev_active /var/log/sway.log; grep -n 'ev_active\|ev_keymap\|im_' /var/log/sway.log | head -20" 5
