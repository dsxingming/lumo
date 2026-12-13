#!/bin/bash
echo "=== config dir contents with sizes ==="
python3 /opt/lumo/serial_cmd.py "ls -la /root/.config/wlpinyin/ 2>/dev/null; echo ---; du -sh /root/.config/wlpinyin 2>/dev/null" 4
echo
echo "=== rime tools installed? ==="
python3 /opt/lumo/serial_cmd.py "ls /usr/bin/ | grep -i rime; echo ---; ls /usr/lib/librime* 2>/dev/null; echo ---; ls /usr/share/lumo/rime/" 4
echo
echo "=== any log files anywhere ==="
python3 /opt/lumo/serial_cmd.py "find / -name 'rime*.log' -o -name '*.INFO' 2>/dev/null | head -5" 5
