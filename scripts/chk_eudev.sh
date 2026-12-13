#!/bin/bash
cd /opt/lumo/buildroot
echo "=== defconfig on server ==="
grep -n "EUDEV\|UDEV" /opt/lumo/lumo-os/configs/lumo_x86_64_defconfig
echo "=== EUDEV lines in .config ==="
grep -i "eudev" .config || echo "no eudev symbol at all"
echo "=== eudev package ==="
ls -d package/eudev 2>/dev/null && head -30 package/eudev/Config.in
echo "=== has_udev providers ==="
grep -rn "HAS_UDEV" package/eudev/ package/systemd/ 2>/dev/null | head
