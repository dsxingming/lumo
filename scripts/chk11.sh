#!/bin/bash
cd /opt/lumo/buildroot
echo "=== kernel version symbols ==="
grep -nE '^config BR2_LINUX_KERNEL_(LATEST|CUSTOM|CIP|RT|VERSION)' linux/Config.in
echo
echo "=== kernel version choice values ==="
sed -n '/^choice/,/^endchoice/p' linux/Config.in | head -40
echo
echo "=== AS_KERNEL handling ==="
grep -rn "AS_KERNEL" toolchain/kernel-headers/ 2>/dev/null | head
grep -rn "BR2_DEFAULT_KERNEL_HEADERS_VERSION" Makefile toolchain/ 2>/dev/null | head
echo
echo "=== linux.mk version block ==="
sed -n '1,40p' linux/linux.mk
