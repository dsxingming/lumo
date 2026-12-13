#!/bin/bash
cd /tmp/wlpinyin
echo "=== rime_engine.c lines 100-145 ==="
sed -n '100,145p' rime_engine.c
