#!/bin/sh
# Lumo OS post-build: runs right after the target rootfs is assembled.
set -e

BOARD_DIR="$(dirname "$0")"

# Make sure the live boot essentials exist.
mkdir -p "${TARGET_DIR}/lumo" \
         "${TARGET_DIR}/etc/sway" \
         "${TARGET_DIR}/lib/modules" \
         "${TARGET_DIR}/usr/share/lumo"

# Live system: no persistent machine-id
: > "${TARGET_DIR}/etc/machine-id"

# /etc/fstab: the live root is an overlay, nothing else to mount
cat > "${TARGET_DIR}/etc/fstab" <<'EOF'
# <device>  <mount>  <type>  <options>  <dump> <pass>
proc        /proc    proc    defaults   0 0
sysfs       /sys     sysfs   defaults   0 0
devpts      /dev/pts devpts  defaults   0 0
tmpfs       /tmp     tmpfs   defaults   0 0
EOF

chmod 0755 "${TARGET_DIR}/etc/init.d/S90lumo" 2>/dev/null || true
chmod 0755 "${TARGET_DIR}/etc/init.d/S00mounts" 2>/dev/null || true
chmod 0755 "${TARGET_DIR}/etc/init.d/S05hostname" 2>/dev/null || true
chmod 0755 "${TARGET_DIR}/usr/bin/lumo-status" 2>/dev/null || true
chmod 0755 "${TARGET_DIR}/usr/bin/lumo-install" 2>/dev/null || true
chmod 0755 "${TARGET_DIR}/usr/bin/lumo-installer" 2>/dev/null || true
chmod 0755 "${TARGET_DIR}/usr/bin/lumo-autostart" 2>/dev/null || true
chmod 0755 "${TARGET_DIR}/usr/bin/lumo-session" 2>/dev/null || true

# ---------------------------------------------------------------------------
# Installer payload
# ---------------------------------------------------------------------------
# 1) the kernel, so an installed system can boot it
if [ -f "${BINARIES_DIR}/bzImage" ]; then
	mkdir -p "${TARGET_DIR}/boot"
	cp -f "${BINARIES_DIR}/bzImage" "${TARGET_DIR}/boot/vmlinuz"
fi

# 2) GRUB: the host toolchain plus module trees. Buildroot has no grub2
#    package, and grub-install is a plain dynamically linked program that
#    runs fine on the (newer) target glibc, so we bundle host binaries.
GRUB_STAGE="${TARGET_DIR}/usr/lib/lumo/grub"
mkdir -p "${GRUB_STAGE}/bin" "${GRUB_STAGE}/lib"
for tool in grub-install grub-mkimage grub-bios-setup grub-probe grub-mkdevicemap grub-editenv; do
	p="$(command -v ${tool} 2>/dev/null || echo /usr/sbin/${tool})"
	[ -x "$p" ] && cp -f "$p" "${GRUB_STAGE}/bin/${tool}" || true
done
for tool in "${GRUB_STAGE}"/bin/*; do
	[ -x "$tool" ] || continue
	ldd "$tool" 2>/dev/null | awk '/=> \//{print $3} /^\t\//{print $1}' | while read -r lib; do
		case "$lib" in
		''|*/libc.so.*|*/ld-linux*) continue ;;
		esac
		[ -f "$lib" ] && cp -f "$lib" "${GRUB_STAGE}/lib/" || true
	done
done
mkdir -p "${TARGET_DIR}/usr/lib/grub"
for plat in i386-pc x86_64-efi; do
	if [ -d "/usr/lib/grub/${plat}" ]; then
		cp -a "/usr/lib/grub/${plat}" "${TARGET_DIR}/usr/lib/grub/" 2>/dev/null || true
	fi
done
echo "lumo: installer payload staged (grub tools: $(ls "${GRUB_STAGE}/bin" | wc -l), libs: $(ls "${GRUB_STAGE}/lib" | wc -l))"

# foot ships its own desktop entries (client/server); we provide a single
# "Terminal" entry, so drop the upstream duplicates to keep the launcher clean.
for f in "${TARGET_DIR}"/usr/share/applications/foot*.desktop; do
	[ -f "$f" ] || continue
	case "$f" in
	*/foot.desktop) ;;          # ours, keep
	*) rm -f "$f" ;;            # foot-client / foot-server
	esac
done

echo "lumo: post-build done"
