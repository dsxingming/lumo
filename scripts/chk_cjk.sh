#!/bin/bash
echo "=== opencc data ==="
python3 /opt/lumo/serial_cmd.py "ls /usr/share/opencc/ 2>/dev/null | head -8; echo ---; du -sh /usr/share/opencc 2>/dev/null" 5
echo
echo "=== fonts ==="
python3 /opt/lumo/serial_cmd.py "ls /usr/share/fonts/ 2>/dev/null; echo ---; find /usr/share/fonts -name '*.tt*' -o -name '*.otf' 2>/dev/null | head; echo ---; fc-match 'sans:lang=zh' 2>/dev/null" 6
echo
echo "=== dict size deployed ==="
python3 /opt/lumo/serial_cmd.py "ls -la /root/.config/wlpinyin/luna_pinyin.dict.yaml; ls -la /root/.config/wlpinyin/build/ 2>/dev/null | head" 5
