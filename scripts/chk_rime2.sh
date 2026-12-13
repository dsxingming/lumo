#!/bin/bash
cd /opt/lumo/buildroot
echo "=== symbol names we need ==="
for s in BR2_PACKAGE_BOOST_REGEX BR2_PACKAGE_LIBGLIB2 BR2_PACKAGE_LEVELDB BR2_PACKAGE_YAML_CPP BR2_PACKAGE_GLOG BR2_PACKAGE_BOOST BR2_PACKAGE_CAIRO BR2_PACKAGE_PANGO BR2_PACKAGE_LIBXKBCOMMON; do
  if grep -rq "config ${s}\$" package/ 2>/dev/null; then echo "  OK   $s"; else echo "  ---- $s"; fi
done
echo
echo "=== librime cmake options ==="
grep -nE "option\(" /tmp/rimestack/librime-1.11.2/CMakeLists.txt | head -20
echo
echo "=== marisa configure/autoreconf needs ==="
head -20 /tmp/rimestack/marisa-trie-0.2.6/configure.ac
echo
echo "=== wlpinyin meson options ==="
cat /tmp/wlpinyin/meson.options
echo
echo "=== wlpinyin glib usage ==="
grep -rnE "GKeyFile|g_key_file|GIO|g_main" /tmp/wlpinyin/*.c | head -8
