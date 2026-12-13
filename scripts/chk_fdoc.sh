#!/bin/bash
D=/opt/lumo/buildroot/output/build/fuzzel-1.11.0
echo "=== doc subdir reference in meson.build ==="
grep -n "subdir('doc')\|subdir(\"doc\")\|docs" "$D/meson.build" | head
echo "=== doc/meson.build ==="
head -20 "$D/doc/meson.build"
echo "=== any docs option ==="
grep -rn "docs" "$D/meson_options.txt" 2>/dev/null || echo "no docs option"
