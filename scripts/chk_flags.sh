#!/bin/bash
cd /tmp/wlpinyin
echo "=== im_activated / im_enabled assignments ==="
grep -rn "im_activated\|im_enabled" *.c *.h
echo
echo "=== activate/deactivate handlers ==="
grep -n -A12 "handle_activate" im.c | head -40
