#!/bin/bash
cd /tmp && rm -rf lrnew && mkdir lrnew && cd lrnew
for v in 1.16.1 1.18.0; do
  echo "############ librime $v ############"
  curl -sL -o "lr-$v.tar.gz" "https://github.com/rime/librime/archive/refs/tags/$v.tar.gz"
  tar xzf "lr-$v.tar.gz" 2>/dev/null
  D=$(ls -d librime-$v)
  grep -nE "find_package\((Opencc|Marisa|Boost|Glog|YamlCpp|LevelDb)" "$D/CMakeLists.txt"
  echo "--- opencc guarded? ---"
  grep -nE "ENABLE_OPENCC|BUILD_OPENCC|Opencc" "$D/CMakeLists.txt" | head -8
  echo "--- gears registration ---"
  grep -rn "simplifier" "$D/src/rime/gear/gears.cc" | head -3
  echo
done
