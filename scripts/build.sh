#!/bin/bash
# Lumo OS build driver (runs on the build server)
cd /opt/lumo/buildroot || exit 1
export BR2_EXTERNAL=/opt/lumo/lumo-os
# building as root: autoconf-based host packages refuse by default
export FORCE_UNSAFE_CONFIGURE=1
export BR2_JLEVEL="$(nproc)"

echo "=== build start: $(date) ==="
rm -f /opt/lumo/build.done
# scp from Windows does not preserve the exec bit: fix the hook scripts
find /opt/lumo/lumo-os/board/lumo -type f \( -name '*.sh' -o -name 'init' \) -exec chmod 0755 {} \;
find /opt/lumo/lumo-os/board/lumo/rootfs-overlay -type f \
	\( -path '*/usr/bin/*' -o -path '*/etc/init.d/*' \) -exec chmod 0755 {} \;
chmod 0644 /opt/lumo/lumo-os/board/lumo/rootfs-overlay/etc/inittab 2>/dev/null || true
if [ "$1" = "fresh" ]; then
	echo "wiping output/ (keeps dl/ cache)"
	rm -rf /opt/lumo/buildroot/output
fi
make -s lumo_x86_64_defconfig || { echo "DEFCONFIG FAILED"; echo "rc=1" > /opt/lumo/build.done; exit 1; }
make -j"$(nproc)" 2>&1
rc=$?
echo "=== build end: $(date) rc=$rc ==="
if [ $rc -eq 0 ]; then
	ls -la output/images/
fi
echo "rc=$rc" > /opt/lumo/build.done
exit $rc
