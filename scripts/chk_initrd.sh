#!/bin/bash
T=/opt/lumo/buildroot/output/target
H=/opt/lumo/buildroot/output/host
echo "=== busybox interpreter ==="
$H/bin/x86_64-buildroot-linux-gnu-readelf -l "$T/bin/busybox" 2>/dev/null | grep -i interpreter
echo "=== busybox NEEDED ==="
$H/bin/x86_64-buildroot-linux-gnu-readelf -d "$T/bin/busybox" 2>/dev/null | grep NEEDED
echo "=== target lib layout ==="
ls -la "$T" | grep -E 'lib' 
echo "--- lib64 ---"
ls -la "$T/lib64" 2>/dev/null | head
echo "--- lib (loader) ---"
ls -la "$T/lib" | grep -E 'ld-|libc\.' | head
echo "=== initramfs contents ==="
mkdir -p /tmp/irx && rm -rf /tmp/irx/* 
cd /tmp/irx && gzip -dc /opt/lumo/buildroot/output/images/initrd.img | cpio -idm --quiet 2>/dev/null
ls -la /tmp/irx
echo "--- /tmp/irx/lib ---"
ls -la /tmp/irx/lib 2>/dev/null
echo "--- init mode ---"
ls -la /tmp/irx/init
head -1 /tmp/irx/init
