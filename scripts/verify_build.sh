#!/bin/bash
set -u
K=/opt/lumo/buildroot/output/build/linux-6.18.7/.config
echo "=== vmwgfx in kernel config ==="
grep -E "CONFIG_DRM_VMWGFX" "$K" || echo "MISSING"
echo "=== vmwgfx in the built bzImage (symbol presence) ==="
strings /opt/lumo/buildroot/output/build/linux-6.18.7/vmlinux 2>/dev/null | grep -c "vmwgfx" || true
echo "=== grub.cfg inside ISO ==="
mkdir -p /tmp/isochk && rm -rf /tmp/isochk/*
xorriso -osirrox on -indev /opt/lumo/buildroot/output/images/lumo.iso \
	-extract /boot/grub/grub.cfg /tmp/isochk/grub.cfg 2>/dev/null >/dev/null
head -12 /tmp/isochk/grub.cfg 2>/dev/null || echo "extract failed"
