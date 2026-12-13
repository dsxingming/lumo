#!/bin/bash
cd /tmp && rm -rf ime && mkdir ime && cd ime

get() {
  echo "--- $1 ---"
  curl -sL -w "http=%{http_code} size=%{size_download}\n" -o "$2" "$3" | tail -1
}

get "fcitx5" fcitx5.tar.gz https://github.com/fcitx/fcitx5/archive/refs/tags/5.1.11.tar.gz
get "libime" libime.tar.gz https://github.com/fcitx/libime/archive/refs/tags/1.1.9.tar.gz
get "chinese-addons" addons.tar.gz https://github.com/fcitx/fcitx5-chinese-addons/archive/refs/tags/5.1.7.tar.gz
get "ecm" ecm.tar.gz https://github.com/KDE/extra-cmake-modules/archive/refs/tags/v6.0.0.tar.gz

for f in fcitx5 libime addons ecm; do
  [ -s "$f.tar.gz" ] && tar xzf "$f.tar.gz" 2>/dev/null && echo "$f extracted"
done
ls -d */

echo
echo "=== fcitx5 required packages ==="
grep -nE "find_package|pkg_search_module|pkg_check_modules" fcitx5-5.1.11/CMakeLists.txt | head -40

echo
echo "=== libime required packages ==="
grep -nE "find_package|pkg_search_module|pkg_check_modules" libime-1.1.9/CMakeLists.txt | head -25

echo
echo "=== chinese-addons required packages ==="
grep -nE "find_package|pkg_search_module|pkg_check_modules" fcitx5-chinese-addons-5.1.7/CMakeLists.txt | head -25
