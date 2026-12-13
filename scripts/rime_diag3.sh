#!/bin/bash
echo "=== config + state dirs now ==="
python3 /opt/lumo/serial_cmd.py "ls /root/.config/wlpinyin/ 2>/dev/null; echo ---; ls /root/.local/state/wlpinyin/ 2>/dev/null; echo ---; ls /root/.config/wlpinyin/build/ 2>/dev/null | head" 5
echo
echo "=== rime INFO log tail ==="
python3 /opt/lumo/serial_cmd.py "cat /root/.local/state/wlpinyin/rime.*INFO*.log 2>/dev/null | tail -40" 6
echo
echo "=== rime WARNING/ERROR log ==="
python3 /opt/lumo/serial_cmd.py "cat /root/.local/state/wlpinyin/rime.*WARNING*.log /root/.local/state/wlpinyin/rime.*ERROR*.log 2>/dev/null | tail -20" 5
