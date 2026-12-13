#!/bin/bash
# Full rebuild from scratch: generic CPU + graphics stack
set -e
find /opt/lumo/lumo-os/board/lumo -type f \( -name '*.sh' -o -name 'init' \) -exec chmod 0755 {} \;
find /opt/lumo/lumo-os/board/lumo/rootfs-overlay -type f \
	\( -path '*/usr/bin/*' -o -path '*/etc/init.d/*' \) -exec chmod 0755 {} \;

cd /opt/lumo/buildroot
export BR2_EXTERNAL=/opt/lumo/lumo-os
export FORCE_UNSAFE_CONFIGURE=1

rm -rf output
rm -f /opt/lumo/build.done
echo "=== full build start $(date) ==="
make -s lumo_x86_64_defconfig || { echo "DEFCONFIG FAILED"; exit 1; }
make -j"$(nproc)" 2>&1
rc=$?
echo "=== full build end $(date) rc=$rc ==="
[ $rc -eq 0 ] && ls -la output/images/
echo "rc=$rc" > /opt/lumo/build.done
exit $rc
