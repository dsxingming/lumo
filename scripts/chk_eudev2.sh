#!/bin/bash
echo "=== defconfig ==="
grep -n "EUDEV" /opt/lumo/lumo-os/configs/lumo_x86_64_defconfig || echo "NOT IN DEFCONFIG"
echo "=== .config eudev ==="
grep -in "eudev" /opt/lumo/buildroot/.config || echo "NOT IN .config"
echo "=== eudev Config.in head ==="
head -12 /opt/lumo/buildroot/package/eudev/Config.in
echo "=== unmet deps? ==="
cd /opt/lumo/buildroot
grep -E '^BR2_USE_MMU=|^BR2_USE_WCHAR=|^BR2_STATIC_LIBS=|^BR2_INIT_OPENRC=|^BR2_PACKAGE_SYSTEMD=' .config
