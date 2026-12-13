#!/bin/bash
echo "=== dictionary file in image ==="
python3 /opt/lumo/serial_cmd.py "ls -la /usr/share/lumo/rime/luna_pinyin.dict.yaml; head -20 /usr/share/lumo/rime/luna_pinyin.dict.yaml" 5
echo
echo "=== a known entry ==="
python3 /opt/lumo/serial_cmd.py "grep -a -m2 '^你' /usr/share/lumo/rime/luna_pinyin.dict.yaml | od -c | head -4" 5
echo
echo "=== schema header ==="
python3 /opt/lumo/serial_cmd.py "head -22 /usr/share/lumo/rime/luna_pinyin_simp.schema.yaml" 5
