#!/bin/bash
echo "=== board init has mount --move? ==="
grep -c "mount --move" /opt/lumo/lumo-os/board/lumo/initramfs/init
chmod +x /opt/lumo/lumo-os/board/lumo/post-image.sh
export BINARIES_DIR=/opt/lumo/buildroot/output/images
export TARGET_DIR=/opt/lumo/buildroot/output/target
export BUILD_DIR=/opt/lumo/buildroot/output/build
export HOST_DIR=/opt/lumo/buildroot/output/host
bash /opt/lumo/lumo-os/board/lumo/post-image.sh 2>&1 | grep -E "lumo:|ERROR"
echo "=== initrd check ==="
rm -rf /tmp/irc4 && mkdir -p /tmp/irc4
cd /tmp/irc4 && gzip -dc /opt/lumo/buildroot/output/images/initrd.img | cpio -idm --quiet 2>/dev/null
grep -c "mount --move" /tmp/irc4/init
echo "=== boot test ==="
bash /opt/lumo/qemu_test.sh /opt/lumo/buildroot/output/images/lumo.iso 40 Nehalem 2>&1 | tail -10
