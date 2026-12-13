#!/bin/bash
cd /tmp/wlpinyin
echo "=== config.c keys ==="
grep -nE '"[a-z_]+"' config.c | head -40
echo
echo "=== default mode / ascii handling ==="
grep -nE "ascii|toggle|Ctrl|ctrl|mode" main.c im.c config.c | head -30
echo
echo "=== rpc commands ==="
grep -nE "strcmp|command|toggle|enable|disable" rpc.c | head -20
