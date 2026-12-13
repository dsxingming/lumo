#!/bin/bash
echo "=== does busybox nc support -U? ==="
python3 /opt/lumo/serial_cmd.py "nc --help 2>&1 | head -12" 4
echo
echo "=== try RPC status via nc -U ==="
python3 /opt/lumo/serial_cmd.py "echo status | nc -U /run/user/0/wlpinyin.sock 2>&1 | head -3" 4
echo
echo "=== ctrl events for the last tap ==="
python3 /opt/lumo/serial_cmd.py "grep Control_L /var/log/sway.log | tail -6" 4
