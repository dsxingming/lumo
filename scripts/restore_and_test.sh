#!/bin/bash
set -e
K=/opt/lumo/buildroot/output/build/linux-6.18.7/arch/x86/boot/bzImage
I=/opt/lumo/buildroot/output/images
ls -la "$K"
cp -f "$K" "$I/bzImage"
bash /opt/lumo/rerun_postimage.sh >/dev/null 2>&1 || true
ls -la "$I"
bash /opt/lumo/qemu_test.sh "$I/lumo.iso" 40 Nehalem 2>&1 | tail -12
