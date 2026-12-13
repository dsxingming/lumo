#!/bin/sh
# Lumo OS post-image: build the tiny initramfs, then the hybrid ISO.
set -e

BOARD_DIR="$(dirname "$0")"
IMAGES="${BINARIES_DIR}"
ROOTFS="${TARGET_DIR}"

echo "lumo: building initramfs"
IR="${BUILD_DIR}/lumo-initramfs"
rm -rf "$IR"
mkdir -p "$IR/bin" "$IR/lib" "$IR/dev" "$IR/proc" "$IR/sys" "$IR/run" \
         "$IR/mnt" "$IR/newroot"

# busybox + applet symlinks (no /usr split, PATH covers /bin)
cp -a "${ROOTFS}/bin/busybox" "$IR/bin/busybox"
for applet in sh mount umount mkdir rmdir cat echo ls sleep switch_root mdev \
              dmesg grep sed awk readlink blkid find chroot mknod sync \
              test [ tr cut head tail printf reboot poweroff halt vi less \
              dd ln cp mv rm chmod date uname ps kill; do
	ln -sf busybox "$IR/bin/$applet"
done

# glibc loader lives in /lib, but binaries ask for /lib64/ld-linux-x86-64.so.2
ln -sfn lib "$IR/lib64"

# Copy loader + shared libs. The globs MUST stay unquoted or they never expand.
for f in "${ROOTFS}"/lib/ld-*.so* \
         "${ROOTFS}"/lib/libc.so* "${ROOTFS}"/lib/libc-*.so* \
         "${ROOTFS}"/lib/libresolv.so* "${ROOTFS}"/lib/libresolv-*.so* \
         "${ROOTFS}"/lib/libm.so* "${ROOTFS}"/lib/libm-*.so* \
         "${ROOTFS}"/lib/libpthread.so* "${ROOTFS}"/lib/libpthread-*.so* \
         "${ROOTFS}"/lib/libdl.so* "${ROOTFS}"/lib/libdl-*.so* \
         "${ROOTFS}"/lib/librt.so* "${ROOTFS}"/lib/librt-*.so*; do
	[ -e "$f" ] || continue
	cp -a "$f" "$IR/lib/"
done

cp -a "${BOARD_DIR}/initramfs/init" "$IR/init"
chmod 0755 "$IR/init"

# Hard requirement: without the loader the kernel panics with "No working init"
[ -e "${IR}/lib64/ld-linux-x86-64.so.2" ] || {
	echo "lumo: ERROR - dynamic loader missing in initramfs"
	ls -la "$IR/lib" || true
	exit 1
}

( cd "$IR" && find . -print0 | cpio --null -o -H newc --quiet | gzip -9 ) \
	> "${IMAGES}/initrd.img"
echo "lumo: initrd.img = $(du -h "${IMAGES}/initrd.img" | cut -f1)"

echo "lumo: assembling ISO tree"
ISODIR="${BUILD_DIR}/lumo-iso"
rm -rf "$ISODIR"
mkdir -p "$ISODIR/boot/grub" "$ISODIR/lumo/live"

cp -a "${IMAGES}/bzImage"   "$ISODIR/boot/vmlinuz"
cp -a "${IMAGES}/initrd.img" "$ISODIR/boot/initrd.img"
cp -a "${IMAGES}/rootfs.squashfs" "$ISODIR/lumo/live/filesystem.squashfs"
cp -a "${BOARD_DIR}/grub/grub.cfg" "$ISODIR/boot/grub/grub.cfg"

echo "lumo: building hybrid ISO"
rm -f "${IMAGES}/lumo.iso"
grub-mkrescue --compress=xz -o "${IMAGES}/lumo.iso" "$ISODIR" -- -volid LUMO >/dev/null
echo "lumo: ${IMAGES}/lumo.iso = $(du -h "${IMAGES}/lumo.iso" | cut -f1)"
