#!/bin/bash
D=/opt/lumo/buildroot/output/build/librime-1.11.2
echo "=== CMakeLists around opencc ==="
sed -n '135,150p' "$D/CMakeLists.txt"
echo
echo "=== opencc option? ==="
grep -rn "OPENCC\|Opencc\|opencc" "$D/CMakeLists.txt" | head
echo
echo "=== source usage ==="
grep -rn "opencc" "$D/src/" --include='*.cc' --include='*.h' -i | head -10
echo
echo "=== is there a build flag guarding it ==="
grep -rn "ENABLE_OPENCC\|HAVE_OPENCC" "$D/src/" "$D/CMakeLists.txt" | head
