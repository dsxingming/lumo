#!/bin/bash
cd /tmp/wlpinyin
echo "=== rime_engine.c lines 140-260 ==="
sed -n '140,260p' rime_engine.c
echo
echo "=== im.c lines 1-30 (key entry) ==="
sed -n '1,30p' im.c
