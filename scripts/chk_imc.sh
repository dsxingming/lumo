#!/bin/bash
cd /tmp/wlpinyin
echo "=== im.c: key dispatch (lines 30-120) ==="
sed -n '30,120p' im.c
