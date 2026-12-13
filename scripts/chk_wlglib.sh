#!/bin/bash
cd /tmp/wlpinyin
echo "=== all glib references ==="
grep -rn "glib\|g_key_file\|g_strdup\|g_free\|GIO" --include='*.c' --include='*.h' --include='*.build' . | head -20
echo
echo "=== meson.build full ==="
cat meson.build
