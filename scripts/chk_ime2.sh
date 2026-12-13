#!/bin/bash
echo "############ pliers ############"
cd /tmp/pliers 2>/dev/null || exit 1
echo "=== Cargo.toml ==="
cat Cargo.toml 2>/dev/null | head -60
echo
echo "=== source size ==="
du -sh . 2>/dev/null
find . -name '*.rs' | wc -l
echo
echo "=== license ==="
head -3 LICENSE-MIT
echo
echo "############ wlpinyin ############"
cd /tmp/wlpinyin
echo "=== LICENSE ==="
head -5 LICENSE
echo "=== meson.build deps ==="
grep -nE "dependency\(|cc.find_library" meson.build
echo "=== dict/wordlist sizes in pliers repo ==="
ls -la /tmp/pliers/tools 2>/dev/null | head
