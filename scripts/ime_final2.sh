#!/bin/bash
bash /opt/lumo/ime_final.sh 2>&1 | tail -6
echo "=== committed bytes ==="
python3 /opt/lumo/serial_cmd.py "grep -a upd_text /var/log/sway.log | tail -2 | od -c | head -5" 5
echo "=== rime errors ==="
python3 /opt/lumo/serial_cmd.py "cat /root/.local/state/wlpinyin/rime.*ERROR*.log 2>/dev/null | tail -4" 4
