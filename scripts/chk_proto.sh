#!/bin/bash
cd /opt/lumo/buildroot
echo "=== glib package name? ==="
ls package | grep -i glib
echo
echo "=== wlroots: input-method / popup support ==="
W=$(ls -d output/build/wlroots-*/ 2>/dev/null | head -1)
echo "wlroots dir: $W"
ls "$W/types" 2>/dev/null | grep -iE "input_method|input_popup|popup"
echo "--- protocol xml present? ---"
ls "$W"/protocol/*.xml 2>/dev/null | grep -iE "input-method|input-popup" | head
echo "--- generated protocol code ---"
find "$W" -name '*input-method*' 2>/dev/null | head -5
find "$W" -name '*input-popup*' 2>/dev/null | head -5
echo
echo "=== sway binary: does it reference input-method? ==="
strings output/target/usr/bin/sway 2>/dev/null | grep -iE "zwp_input_method|input_method_v2" | head -5
echo
echo "=== does installed target have the protocol in wayland-protocols? ==="
find output/host -name "*input-method*" 2>/dev/null | head -5
