#!/bin/bash
D=/opt/lumo/buildroot/output/build/librime-1.11.2
echo "=== plugins dir contents ==="
ls -la "$D/plugins" 2>/dev/null | head -20
echo
echo "=== plugins/CMakeLists.txt lines 30-60 ==="
sed -n '30,60p' "$D/plugins/CMakeLists.txt"
echo
echo "=== is CMakeFiles inside plugins? ==="
ls -la "$D/plugins/CMakeFiles" 2>/dev/null | head -5
echo
echo "=== tarball content sample ==="
tar tzf /opt/lumo/buildroot/dl/librime/librime-1.11.2.tar.gz 2>/dev/null | grep -E "plugins/" | head -10
