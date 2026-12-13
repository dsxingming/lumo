#!/bin/bash
set -e
cd /tmp
rm -rf ime && mkdir ime && cd ime

echo "=== fcitx5 CMakeLists deps ==="
curl -sL -o fcitx5.tar.xz https://github.com/fcitx/fcitx5/releases/download/5.1.11/fcitx5-5.1.11.tar.xz 2>/dev/null || true
if [ -s fcitx5.tar.xz ]; then
  tar xf fcitx5.tar.xz
  D=$(ls -d fcitx5-*/ | head -1)
  grep -nE "find_package|pkg_check_modules" "$D/CMakeLists.txt" | head -40
  echo "--- version ---"
  grep -nE "project\(|ECM" "$D/CMakeLists.txt" | head -5
else
  echo "download failed"
fi

echo
echo "=== libime deps ==="
curl -sL -o libime.tar.xz https://github.com/fcitx/libime/releases/download/1.1.9/libime-1.1.9.tar.xz 2>/dev/null || true
if [ -s libime.tar.xz ]; then
  tar xf libime.tar.xz
  D=$(ls -d libime-*/ | head -1)
  grep -nE "find_package|pkg_check_modules" "$D/CMakeLists.txt" | head -30
else
  echo "download failed"
fi
