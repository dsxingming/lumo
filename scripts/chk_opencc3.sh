#!/bin/bash
D=/opt/lumo/buildroot/output/build/opencc-1.1.9
echo "=== data/CMakeLists.txt (full) ==="
cat "$D/data/CMakeLists.txt" | head -80
echo
echo "=== bundled marisa? ==="
ls -d "$D"/src/third_party/* 2>/dev/null | head
ls "$D"/deps 2>/dev/null | head
find "$D" -maxdepth 3 -type d -name 'marisa*' 2>/dev/null | head
