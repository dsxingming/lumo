#!/bin/bash
F=/opt/lumo/buildroot/output/build/foot-1.24.0
echo "=== foot ime.c: enable/disable calls ==="
grep -n "text_input_v3_enable\|text_input_v3_disable\|ime_enable\|ime_disable" "$F/ime.c" | head -20
echo
echo "=== when called ==="
grep -n -B3 -A3 "text_input_v3_enable" "$F/ime.c" | head -30
echo
echo "=== foot meson ime option? ==="
grep -n "ime" "$F/meson.build" | head -10
grep -n "ime" "$F/meson_options.txt" 2>/dev/null | head
