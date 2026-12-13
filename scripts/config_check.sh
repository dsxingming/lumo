#!/bin/bash
cd /opt/lumo/buildroot
export BR2_EXTERNAL=/opt/lumo/lumo-os
make -s lumo_x86_64_defconfig || { echo "DEFCONFIG FAILED"; exit 1; }

echo "=== requested symbols ==="
for s in BR2_x86_64 BR2_x86_corei7 BR2_TOOLCHAIN_BUILDROOT_CXX BR2_ENABLE_LOCALE \
         BR2_GENERATE_LOCALE BR2_INIT_BUSYBOX BR2_TARGET_GENERIC_GETTY_PORT \
         BR2_LINUX_KERNEL BR2_LINUX_KERNEL_CUSTOM_VERSION \
         BR2_LINUX_KERNEL_CUSTOM_CONFIG_FILE BR2_LINUX_KERNEL_ZSTD \
         BR2_TARGET_ROOTFS_SQUASHFS BR2_TARGET_ROOTFS_SQUASHFS4_XZ \
         BR2_PACKAGE_NANO BR2_ROOTFS_OVERLAY BR2_ROOTFS_POST_BUILD_SCRIPT \
         BR2_ROOTFS_POST_IMAGE_SCRIPT BR2_PACKAGE_BUSYBOX; do
  line=$(grep -E "^${s}=|^# ${s} is not set$" .config | head -1)
  if [ -z "$line" ]; then printf '  MISSING  %s\n' "$s"; else printf '  %s\n' "$line"; fi
done

echo "=== external path substitution ==="
grep -E '^BR2_ROOTFS_OVERLAY=|^BR2_ROOTFS_POST_BUILD_SCRIPT=|^BR2_ROOTFS_POST_IMAGE_SCRIPT=|^BR2_LINUX_KERNEL_CUSTOM_CONFIG_FILE=' .config

echo "=== kconfig warnings ==="
make -s lumo_x86_64_defconfig 2>&1 | grep -i 'warning' | head -20
echo "CONFIG_CHECK_DONE"
