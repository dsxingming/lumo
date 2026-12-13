#!/bin/bash
cd /opt/lumo/buildroot
echo "===== merge_config tool ====="
ls -l support/kconfig/merge_config.sh 2>/dev/null || echo MISSING

echo
echo "===== libc choice symbol ====="
grep -rn "config BR2_TOOLCHAIN_BUILDROOT_LIBC" toolchain/toolchain-buildroot/Config.in
sed -n '1,40p' toolchain/toolchain-buildroot/Config.in

echo
echo "===== squashfs / cpio ====="
grep -rn "^config BR2_TARGET_ROOTFS_SQUASHFS$\|^config BR2_TARGET_ROOTFS_CPIO" fs/ 2>/dev/null | head

echo
echo "===== mesa swrast ====="
grep -n "SWRAST" package/mesa3d/Config.in
grep -n -B2 -A8 "GALLIUM_DRIVER_SWRAST" package/mesa3d/Config.in | head -20

echo
echo "===== mesa opengl options ====="
grep -nE "^config BR2_PACKAGE_MESA3D_(OPENGL|GALLIUM|VULKAN|LIBGLES|EGL)" package/mesa3d/Config.in | head -20
