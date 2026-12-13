#!/bin/bash
cd /opt/lumo/buildroot
echo "=== current .config: libc / headers ==="
grep -E '^BR2_TOOLCHAIN_BUILDROOT_LIBC=|^BR2_TOOLCHAIN_BUILDROOT_GLIBC=|^BR2_TOOLCHAIN_BUILDROOT_UCLIBC=|^BR2_KERNEL_HEADERS' .config
echo
echo "=== defconfig on server ==="
grep -E 'GLIBC|KERNEL_HEADERS|LINUX_KERNEL_CUSTOM_VERSION' /opt/lumo/lumo-os/configs/lumo_x86_64_defconfig
echo
echo "=== nested dirs? ==="
ls -d /opt/lumo/lumo-os/lumo-os 2>/dev/null || echo "no nested dir"
echo
echo "=== default headers logic ==="
grep -n "BR2_KERNEL_HEADERS_AS_KERNEL" toolchain/kernel-headers/Config.in | head -5
sed -n '1,60p' toolchain/kernel-headers/Config.in
