#!/bin/bash
echo "=== run autostart manually (capture output) ==="
python3 /opt/lumo/serial_cmd.py "sh -x /usr/bin/lumo-autostart > /tmp/as.log 2>&1 & sleep 6; cat /tmp/as.log" 8
echo "=== processes ==="
python3 /opt/lumo/serial_cmd.py "ps ax | grep -E 'foot|lumo-install' | grep -v grep | head -4" 3
