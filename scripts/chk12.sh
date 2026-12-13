#!/bin/bash
cd /opt/lumo/buildroot
export BR2_EXTERNAL=/opt/lumo/lumo-os
make -s lumo_x86_64_defconfig || exit 1
echo "=== libc / headers ==="
grep -E '^BR2_TOOLCHAIN_BUILDROOT_LIBC=|^BR2_TOOLCHAIN_BUILDROOT_GLIBC=|^BR2_KERNEL_HEADERS_6_18=|^BR2_KERNEL_HEADERS_AS_KERNEL=|^BR2_TOOLCHAIN_BUILDROOT_LOCALE=|^BR2_GENERATE_LOCALE=|^BR2_PACKAGE_NANO=' .config
echo "=== host tuple would be ==="
grep -E '^BR2_TOOLCHAIN_BUILDROOT_LIBC=' .config | sed 's/.*="\(.*\)"/\1/'
echo "=== stale uclibc sysroot ==="
ls -d output/host/x86_64-buildroot-linux-* 2>/dev/null
