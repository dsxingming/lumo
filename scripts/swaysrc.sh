#!/bin/bash
set -e
cd /tmp
rm -rf sway-src sway.tar.gz
curl -sL -o sway.tar.gz https://github.com/swaywm/sway/archive/refs/tags/1.11.tar.gz
tar xzf sway.tar.gz
cd sway-1.11

echo "===== meson.build: systemd/sd-bus/tray ====="
grep -nE "libsystemd|sd_bus|sd-bus|systemd|tray" meson.build

echo
echo "===== source: systemd includes ====="
grep -rn "systemd/sd-bus\|sd_bus_" src/ include/ 2>/dev/null | head -20

echo
echo "===== files using sd_bus ====="
grep -rln "sd_bus" src/ include/ 2>/dev/null

echo
echo "===== tray meson option ====="
grep -n -A5 "option('tray'" meson_options.txt

echo
echo "===== other hard deps ====="
grep -nE "dependency\('" meson.build | head -40
echo "SWAYSRC_DONE"
