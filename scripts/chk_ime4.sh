#!/bin/bash
echo "=== buildroot libs (correct section) ==="
cd /opt/lumo/buildroot
for p in glib glib2 librime leveldb marisa yaml-cpp glog boost cairo pango sqlite fontconfig freetype; do
  if [ -d "package/$p" ]; then echo "  OK   $p"; else echo "  ---- $p"; fi
done

echo
echo "=== pliers: compositor requirements ==="
cd /tmp/pliers
grep -inE "sway|wlroots|compositor|popup_surface|输入法协议|要求" README.md | head -20

echo
echo "=== pliers: does it need zwp_input_popup_surface_v2? ==="
grep -l "popup_surface" -r crates/ 2>/dev/null | head
grep -rn "zwp_input_popup_surface" crates/*/src/*.rs 2>/dev/null | head -3

echo
echo "=== dict sizes from releases (README) ==="
grep -inE "MB|词库|pinyin.db" README.md docs/installation.md 2>/dev/null | head -15
