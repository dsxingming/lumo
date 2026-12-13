#!/bin/bash
echo "=== decompile the built table to inspect text column ==="
python3 /opt/lumo/serial_cmd.py "cd /root/.config/wlpinyin/build && rime_table_decompiler luna_pinyin.table.bin 2>/dev/null | head -25" 6
