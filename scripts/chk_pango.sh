#!/bin/bash
cd /opt/lumo/buildroot
echo "=== buildroot pango options ==="
grep -nE "CONF_OPTS|fontconfig|DEPENDENCIES" package/pango/pango.mk | head -20
echo
echo "=== is pango fontconfig enabled in .config ==="
grep -E "^BR2_PACKAGE_PANGO|^BR2_PACKAGE_FONTCONFIG" .config
echo
echo "=== target pango modules ==="
ls /opt/lumo/buildroot/output/target/usr/lib/pango/ 2>/dev/null
find /opt/lumo/buildroot/output/target/usr/lib -name 'libpango*' | head -5
echo
echo "=== does popup set a font description? ==="
grep -n "font_description\|set_family\|pango_font_description" /tmp/wlpinyin/popup_renderer.c
