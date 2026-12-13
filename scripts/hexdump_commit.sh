#!/bin/bash
echo "=== hexdump of committed text log lines ==="
python3 /opt/lumo/serial_cmd.py "grep -a 'upd_text' /var/log/sway.log | tail -3 | od -c | head -8" 5
echo
echo "=== also raw bytes ==="
python3 /opt/lumo/serial_cmd.py "grep -a 'upd_text' /var/log/sway.log | tail -1 | hexdump -C 2>/dev/null | head -3" 5
