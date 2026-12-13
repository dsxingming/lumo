#!/bin/bash
D=/opt/lumo/buildroot/output/build/opencc-1.1.9
echo "=== data/CMakeLists.txt ==="
sed -n '1,60p' "$D/data/CMakeLists.txt"
echo
echo "=== where is opencc_dict referenced ==="
grep -rn "opencc_dict" "$D"/data/CMakeLists.txt "$D"/CMakeLists.txt 2>/dev/null | head
echo
echo "=== simplifier references in librime ==="
L=/opt/lumo/buildroot/output/build/librime-1.11.2
grep -rn "Simplifier" "$L/src" --include='*.cc' --include='*.h' | head -10
echo "--- gear registration file ---"
ls "$L/src/rime/gear/" | head -30
