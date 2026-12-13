#!/bin/bash
cd /opt/lumo/buildroot
echo "=== installer building blocks available in buildroot ==="
for p in dialog newt slang e2fsprogs dosfstools parted gptfdisk util-linux \
         grub2 grub2-tools rsync tar squashfs-tools cryptsetup lvm2 \
         nano bash; do
	if [ -d "package/$p" ]; then
		echo "  OK   $p"
	else
		echo "  ---- $p"
	fi
done

echo
echo "=== what the live image already has ==="
T=/opt/lumo/buildroot/output/target
for b in sfdisk fdisk parted mke2fs mkfs.vfat grub-install dd rsync tar; do
	if [ -x "$T/usr/sbin/$b" ] || [ -x "$T/sbin/$b" ] || [ -x "$T/usr/bin/$b" ] || [ -x "$T/bin/$b" ]; then
		echo "  OK   $b"
	else
		echo "  ---- $b"
	fi
done

echo
echo "=== grub2 package options (efi/pc modules) ==="
ls package/grub2/ 2>/dev/null
grep -nE "^config BR2_TARGET_GRUB2_(X86_64_EFI|I386_PC)" package/grub2/Config.in 2>/dev/null | head
