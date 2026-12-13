#!/bin/bash
cd /tmp && rm -rf rimestack && mkdir rimestack && cd rimestack

echo "=== libRIME versions available ==="
git ls-remote --tags --refs https://github.com/rime/librime.git 2>/dev/null | awk -F/ '{print $3}' | grep -E '^1\.[0-9]+\.[0-9]+$' | sort -V | tail -5

echo
echo "=== fetch librime ==="
curl -sL -o librime.tar.gz https://github.com/rime/librime/archive/refs/tags/1.11.2.tar.gz
echo "size: $(stat -c %s librime.tar.gz 2>/dev/null)"
tar xzf librime.tar.gz 2>/dev/null && ls -d librime*/ 
D=$(ls -d librime-*/ | head -1)
echo "--- CMakeLists deps ---"
grep -nE "find_package|pkg_check_modules|add_subdirectory" "$D/CMakeLists.txt" | head -30

echo
echo "=== fetch marisa ==="
curl -sL -o marisa.tar.gz https://github.com/s-yata/marisa-trie/archive/refs/tags/v0.2.6.tar.gz
echo "size: $(stat -c %s marisa.tar.gz 2>/dev/null)"
tar xzf marisa.tar.gz 2>/dev/null && ls -d marisa*/ 
M=$(ls -d marisa-trie-*/ | head -1)
echo "--- build system ---"
ls "$M" | head -15

echo
echo "=== rime luna pinyin data ==="
curl -sL -w "http=%{http_code} size=%{size_download}\n" -o luna.tar.gz https://github.com/rime/rime-luna-pinyin/archive/refs/heads/master.tar.gz | tail -1
tar xzf luna.tar.gz 2>/dev/null && du -sh rime-luna-pinyin-master/* 2>/dev/null | head -10
