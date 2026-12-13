#!/bin/bash
cd /tmp/wlpinyin
echo "=== locale / wcstombs usage ==="
grep -rn "setlocale\|wcstombs\|wcsrtombs\|wcstombs_l\|iconv" *.c *.h | head -20
echo
echo "=== handle_notify (commit text) ==="
grep -n -A15 "static void handle_notify" rime_engine.c | head -30
echo
echo "=== main() locale setup ==="
grep -n -A6 "int main" main.c | head -20
