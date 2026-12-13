#!/bin/bash
cd /opt/lumo/buildroot
echo "=== libc ==="
grep -E '^BR2_TOOLCHAIN_BUILDROOT_LIBC|^BR2_TOOLCHAIN_USES_GLIBC|^BR2_TOOLCHAIN_USES_MUSL|^BR2_TOOLCHAIN_BUILDROOT_GLIBC' .config
echo "=== locale symbols ==="
grep -E 'LOCALE' .config | head -10
echo "=== nano ==="
grep -E '^BR2_PACKAGE_NANO' .config
ls -d package/nano 2>/dev/null || echo "no nano dir"
echo "=== xkeyboard refs ==="
grep -rn "XKEYBOARD_CONFIG" package/ Config.in* 2>/dev/null | head
echo "=== libxkbcommon mk ==="
grep -nE 'DEPENDENCIES|CONF_OPTS|xkb' package/libxkbcommon/libxkbcommon.mk | head -20
echo "=== libxkbcommon Config.in ==="
cat package/libxkbcommon/Config.in
