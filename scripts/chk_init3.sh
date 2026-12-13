#!/bin/bash
echo "=== board init has mount --move? ==="
grep -c "mount --move" /opt/lumo/lumo-os/board/lumo/initramfs/init
echo "=== initrd init has mount --move? ==="
rm -rf /tmp/irc3 && mkdir -p /tmp/irc3
cd /tmp/irc3 && gzip -dc /opt/lumo/buildroot/output/images/initrd.img | cpio -idm --quiet 2>/dev/null
grep -c "mount --move" /tmp/irc3/init || echo "0 (old init)"
echo "=== run post-image verbosely ==="
export BINARIES_DIR=/opt/lumo/buildroot/output/images
export TARGET_DIR=/opt/lumo/buildroot/output/target
export BUILD_DIR=/opt/lumo/buildroot/output/build
export HOST_DIR=/opt/lumo/buildroot/output/host
sh -x /opt/lumo/lumo-os/board/lumo/post-image.sh 2>&1 | tail -15
