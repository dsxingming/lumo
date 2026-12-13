#!/bin/bash
cd /tmp/wlpinyin
echo "=== rime_engine.c lines 35-140 ==="
sed -n '35,140p' rime_engine.c
echo
echo "=== im_engine_toggle definition ==="
grep -rn "im_engine_toggle\|im_engine_handle_key" *.c *.h | head
