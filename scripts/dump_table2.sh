#!/bin/bash
echo "=== decompiled dict: check a known entry ==="
python3 /opt/lumo/serial_cmd.py "cd /root/.config/wlpinyin/build && grep -a -m3 '^你' luna_pinyin.dict.yaml | od -c | head -5" 6
echo
echo "=== entries for ni ==="
python3 /opt/lumo/serial_cmd.py "cd /root/.config/wlpinyin/build && grep -a -m5 'ni\$' luna_pinyin.dict.yaml | od -c | head -6" 6
