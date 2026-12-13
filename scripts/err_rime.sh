echo "=== rime ERROR log (latest) ==="
python3 /opt/lumo/serial_cmd.py "cat /root/.local/state/wlpinyin/rime.*ERROR*.log 2>/dev/null | tail -12" 5
echo "=== files in config dir ==="
python3 /opt/lumo/serial_cmd.py "ls /root/.config/wlpinyin/" 4