#!/bin/bash
cd /tmp/wlpinyin
echo "=== config.c ==="
cat config.c
echo
echo "=== main.c mode init ==="
grep -nE "ascii_mode|engine_init|enable|default" main.c | head -20
