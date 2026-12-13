#!/bin/bash
echo "=== buildroot: libs we would need ==="
cd /opt/lumo/buildroot
for p in glib glib2 librime rime leveldb marisa yaml-cpp glog boost cairo pango fontconfig freetype sqlite rust rustc; do
  [ -d "package/$p" ] && echo "  OK   $p" || echo "  ---- $p"
done

echo
echo "=== pliers: crates that matter ==="
cd /tmp/pliers
grep -A3 -E '^\[dependencies\]' Cargo.toml | head -20
for f in crates/*/Cargo.toml; do
  echo "--- $f ---"
  sed -n '/\[dependencies\]/,/^\[/p' "$f" | head -25
done 2>/dev/null | head -80

echo
echo "=== pliers: dictionary docs ==="
sed -n '1,40p' docs/dictionary.md 2>/dev/null || echo "no docs/dictionary.md"
