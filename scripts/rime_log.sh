#!/bin/bash
echo "=== state dir ==="
python3 /opt/lumo/serial_cmd.py "ls -la /root/.local/state/ 2>/dev/null; echo ---; ls -la /root/.local/state/wlpinyin/ 2>/dev/null" 4
echo
echo "=== rime log ==="
python3 /opt/lumo/serial_cmd.py "find /root -name 'rime*.log' 2>/dev/null; echo ---; cat /root/.local/state/wlpinyin/rime.wlpinyin.log 2>/dev/null | tail -25" 5
echo
echo "=== schema build artifacts ==="
python3 /opt/lumo/serial_cmd.py "ls /root/.config/wlpinyin/build/ 2>/dev/null | head -20" 4
