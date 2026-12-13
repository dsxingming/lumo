#!/bin/bash
cd /opt/lumo/buildroot
echo "=== SWAY in .config ==="
grep -iE 'sway' .config || echo "NONE"
echo "=== WLROOTS / EGL providers ==="
grep -E '^BR2_PACKAGE_WLROOTS=|^BR2_PACKAGE_HAS_LIBEGL=|^BR2_PACKAGE_HAS_LIBGLES=|^BR2_PACKAGE_HAS_LIBGBM=|^BR2_PACKAGE_HAS_UDEV=|^BR2_INSTALL_LIBSTDCPP=|^BR2_TOOLCHAIN_HAS_SYNC_4=|^BR2_USE_WCHAR=' .config
echo "=== package dir ==="
ls -la /opt/lumo/lumo-os/package/sway-lumo/
echo "=== external Config.in ==="
cat /opt/lumo/lumo-os/Config.in
echo "=== kconfig complaints ==="
make -s lumo_x86_64_defconfig 2>&1 | head -20
