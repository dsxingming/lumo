#!/bin/bash
# regenerate only the ISO (grub config changed)
set -e
ISO_TREE=/opt/lumo/buildroot/output/build/lumo-iso
IMAGES=/opt/lumo/buildroot/output/images
BOARD=/opt/lumo/lumo-os/board/lumo

chmod -R u+rw "$ISO_TREE" 2>/dev/null || true
cp -f "$BOARD/grub/grub.cfg" "$ISO_TREE/boot/grub/grub.cfg"
rm -f "$IMAGES/lumo.iso"
grub-mkrescue --compress=xz -o "$IMAGES/lumo.iso" "$ISO_TREE" -- -volid LUMO >/dev/null
ls -la "$IMAGES/lumo.iso"
echo REGEN_OK
