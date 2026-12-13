#!/bin/bash
cd /tmp && rm -rf fz && mkdir fz && cd fz
curl -sL -o f.tar.gz https://codeberg.org/dnkl/fuzzel/archive/1.11.0.tar.gz
echo "size: $(stat -c %s f.tar.gz 2>/dev/null)"
tar xzf f.tar.gz 2>/dev/null && ls -d */
D=$(ls -d fuzzel*/ | head -1)
[ -n "$D" ] && {
  echo "=== meson deps ==="
  grep -nE "dependency\(|cc.find_library" "$D/meson.build" | head -25
  echo "=== version ==="
  grep -nE "version:" "$D/meson.build" | head -3
}
