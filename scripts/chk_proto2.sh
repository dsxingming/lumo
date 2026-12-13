#!/bin/bash
cd /opt/lumo/buildroot
W=output/build/wlroots-0.19.2
echo "=== wlroots: popup_surface implemented? ==="
grep -rn "popup_surface" "$W/types/" "$W/include/" 2>/dev/null | head -5 || echo "NO popup_surface in wlroots"
echo
echo "=== wlroots input-method interface list ==="
grep -oE "zwp_input_method_v2_[a-z_]+|zwp_input_popup_surface_v2_[a-z_]+" "$W"/types/wlr_input_method_v2.c 2>/dev/null | sort -u | head -20
echo
echo "=== wlpinyin popup implementation ==="
cd /tmp/wlpinyin
grep -nE "layer_shell|input_popup|wl_surface_create|xdg_surface|zwlr" popup_renderer.c meson.build 2>/dev/null | head -15
echo
echo "=== wlpinyin text mode option ==="
cat meson.options 2>/dev/null
