#!/bin/bash
echo "=== build progress ==="
tail -3 /opt/lumo/build.log
echo "=== current package ==="
ls -t /opt/lumo/buildroot/output/build/ 2>/dev/null | head -3
echo
echo "=== sway: root check ==="
grep -n "getuid\|geteuid\|as root" /tmp/sway-1.11/sway/main.c | head -10
echo
echo "=== mesa gles/egl symbols ==="
grep -nE "^config BR2_PACKAGE_MESA3D_" /opt/lumo/buildroot/package/mesa3d/Config.in | grep -iE "opengl|gles|egl|gbm"
echo
echo "=== wqy-zenhei size/site ==="
grep -nE "VERSION|SITE" /opt/lumo/buildroot/package/wqy-zenhei/wqy-zenhei.mk
