#!/bin/bash
echo "=== opencc config json files ==="
python3 /opt/lumo/serial_cmd.py "ls /usr/share/opencc/*.json 2>/dev/null | head -5; echo ---; ls /usr/share/opencc | wc -l" 5
echo
echo "=== simplifier in schemas ==="
cd /tmp/wlpinyin
python3 - <<'PY'
import subprocess, glob, os
PY
grep -rn "simplifier" /opt/lumo/buildroot/output/target/usr/share/lumo/rime/*.yaml | head -10
echo
echo "=== luna_pinyin.schema.yaml filters ==="
grep -n -A8 "^  filters:" /opt/lumo/buildroot/output/target/usr/share/lumo/rime/luna_pinyin.schema.yaml | head -20
