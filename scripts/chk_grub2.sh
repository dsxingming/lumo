#!/bin/bash
echo "=== host grub tools ==="
for t in grub-install grub-bios-setup grub-mkimage grub-probe grub-setup grub-mkdevicemap grub-editenv; do
	p=$(command -v $t 2>/dev/null || command -v /usr/sbin/$t 2>/dev/null)
	if [ -n "$p" ]; then
		echo "  OK   $t -> $p ($(stat -c %s "$p") bytes)"
	else
		echo "  ---- $t"
	fi
done
echo
echo "=== what grub-install needs ==="
head -5 /usr/sbin/grub-install 2>/dev/null
echo
echo "=== ISO EFI payload present? ==="
ls -la /opt/lumo/buildroot/output/build/lumo-iso/EFI/BOOT/ 2>/dev/null | head
echo
echo "=== buildroot symbols ==="
cd /opt/lumo/buildroot
for s in BR2_PACKAGE_DIALOG BR2_PACKAGE_E2FSPROGS BR2_PACKAGE_DOSFSTOOLS BR2_PACKAGE_GPTFDISK BR2_PACKAGE_UTIL_LINUX BR2_PACKAGE_RSYNC BR2_PACKAGE_UTIL_LINUX_SFDISK; do
	grep -rq "config ${s}\$" package/ 2>/dev/null && echo "  OK   $s" || echo "  ---- $s"
done
