#!/bin/bash
# fast rootfs+image regen: reinstall overlay into target and rebuild images,
# without recompiling anything.
set -e
cd /opt/lumo/buildroot
export BR2_EXTERNAL=/opt/lumo/lumo-os
export FORCE_UNSAFE_CONFIGURE=1

find /opt/lumo/lumo-os/board/lumo -type f \( -name '*.sh' -o -name 'init' \) -exec chmod 0755 {} \;
find /opt/lumo/lumo-os/board/lumo/rootfs-overlay -type f \
	\( -path '*/usr/bin/*' -o -path '*/etc/init.d/*' \) -exec chmod 0755 {} \;

rm -rf output/target
rm -f output/build/*/.stamp_target_installed
mkdir -p output/images
[ -f output/images/bzImage ] || cp output/build/linux-*/arch/x86/boot/bzImage output/images/ 2>/dev/null || true

make -j2 >/tmp/fast.log 2>&1 || { echo "MAKE FAILED"; tail -25 /tmp/fast.log; exit 1; }
echo "regen ok"
ls -la output/images/
