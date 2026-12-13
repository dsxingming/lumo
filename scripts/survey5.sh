#!/bin/bash
cd /opt/lumo/buildroot
echo "===== board/qemu/x86_64/linux.config ====="
cat board/qemu/x86_64/linux.config
echo
echo "===== symbol name checks ====="
for s in BR2_TOOLCHAIN_BUILDROOT_MUSL BR2_TOOLCHAIN_BUILDROOT_CXX BR2_INIT_BUSYBOX BR2_TARGET_ROOTFS_SQUASHFS BR2_TARGET_ROOTFS_CPIO BR2_LINUX_KERNEL_CONFIG_FRAGMENT_FILES BR2_PACKAGE_MESA3D_GALLIUM_DRIVER_SWRAST BR2_PACKAGE_MESA3D_OPENGL_EGL BR2_PACKAGE_HAS_LIBEGL BR2_PACKAGE_WQY_ZENHEI BR2_PACKAGE_DEJAVU; do
  n=$(grep -rl "config ${s}\$" package/ linux/ system/ 2>/dev/null | head -1)
  if [ -n "$n" ]; then echo "  OK    $s  ($n)"; else echo "  NONE  $s"; fi
done
echo
echo "===== xkb-config / keyboard ====="
ls package | grep -iE 'xkeyboard|xkb'
echo
echo "===== mesa3d package Config.in head ====="
sed -n '1,60p' package/mesa3d/Config.in
