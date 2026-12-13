#!/bin/bash
# Full rebuild: generic CPU baseline + graphics stack
set -e
find /opt/lumo/lumo-os/board/lumo -type f \( -name '*.sh' -o -name 'init' \) -exec chmod 0755 {} \;
find /opt/lumo/lumo-os/board/lumo/rootfs-overlay -type f \
	\( -path '*/usr/bin/*' -o -path '*/etc/init.d/*' \) -exec chmod 0755 {} \;
cd /opt/lumo/buildroot
export BR2_EXTERNAL=/opt/lumo/lumo-os
export FORCE_UNSAFE_CONFIGURE=1
make -s lumo_x86_64_defconfig
echo "=== key config ==="
grep -E '^BR2_x86_64=|^BR2_x86_core|^BR2_PACKAGE_SWAY_LUMO=|^BR2_PACKAGE_MESA3D=|^BR2_PACKAGE_MESA3D_GALLIUM_DRIVER_SOFTPIPE=|^BR2_PACKAGE_FOOT=|^BR2_PACKAGE_WQY_ZENHEI=|^BR2_TOOLCHAIN_BUILDROOT_LIBC=' .config
echo "=== confirm none of the cores are selected ==="
grep -cE '^BR2_x86_core' .config || echo "0 core-specific flags (good)"
