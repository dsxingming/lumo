#!/bin/bash
cd /opt/lumo/buildroot
echo "=== headers related .config ==="
grep -E 'KERNEL_HEADERS|DEFAULT_KERNEL' .config
echo
echo "=== linux-headers Config.in ==="
sed -n '1,80p' package/linux-headers/Config.in
echo
echo "=== available header series ==="
grep -nE '^config BR2_KERNEL_HEADERS_[0-9]' package/linux-headers/Config.in
echo
echo "=== glibc supports condition ==="
grep -n "GLIBC_SUPPORTS" package/glibc/Config.in | head
