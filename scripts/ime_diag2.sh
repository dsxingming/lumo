#!/bin/bash
echo "=== last 40 sway log lines ==="
python3 /opt/lumo/serial_cmd.py "tail -40 /var/log/sway.log" 5
