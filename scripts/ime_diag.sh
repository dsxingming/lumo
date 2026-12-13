#!/bin/bash
echo "=== sway log (wlpinyin / input method lines) ==="
python3 /opt/lumo/serial_cmd.py "grep -iE 'wlpinyin|input.method|ime|rime' /var/log/sway.log | tail -20" 4
echo
echo "=== rime logs in config dir ==="
python3 /opt/lumo/serial_cmd.py "ls -la /root/.config/wlpinyin/*.log /root/.config/wlpinyin/build 2>/dev/null | head -15" 4
echo
echo "=== rime deploy log ==="
python3 /opt/lumo/serial_cmd.py "tail -30 /root/.config/wlpinyin/rime.log 2>/dev/null || tail -30 /root/.config/wlpinyin/log/rime.log 2>/dev/null || echo 'no rime log'" 5
