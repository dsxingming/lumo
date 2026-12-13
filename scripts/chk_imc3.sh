#!/bin/bash
cd /tmp/wlpinyin
echo "=== im.c lines 25-55 ==="
sed -n '25,55p' im.c
echo
echo "=== confirm patch landed in built source ==="
P=$(ls -d /opt/lumo/buildroot/output/build/wlpinyin-*/ 2>/dev/null | head -1)
echo "dir: $P"
grep -n "start in Chinese mode" "$P/rime_engine.c" 2>/dev/null || echo "PATCH NOT IN BUILT SOURCE"
echo
echo "=== rime log (state dir) ==="
python3 /opt/lumo/serial_cmd.py "ls -la /root/.local/state/wlpinyin/ 2>/dev/null; tail -20 /root/.local/state/wlpinyin/rime.wlpinyin.log 2>/dev/null" 5
