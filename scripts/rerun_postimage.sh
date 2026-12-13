#!/bin/bash
# re-run only the post-image stage with the right buildroot env vars
set -e
export BINARIES_DIR=/opt/lumo/buildroot/output/images
export TARGET_DIR=/opt/lumo/buildroot/output/target
export BUILD_DIR=/opt/lumo/buildroot/output/build
export HOST_DIR=/opt/lumo/buildroot/output/host
export BASE_DIR=/opt/lumo/buildroot/output
export BR2_EXTERNAL=/opt/lumo/lumo-os
chmod +x /opt/lumo/lumo-os/board/lumo/post-image.sh
/opt/lumo/lumo-os/board/lumo/post-image.sh
echo "--- initramfs check ---"
mkdir -p /tmp/irchk && rm -rf /tmp/irchk/*
cd /tmp/irchk && gzip -dc "$BINARIES_DIR/initrd.img" | cpio -idm --quiet 2>/dev/null
ls -la /tmp/irchk/lib /tmp/irchk/lib64
echo POSTIMAGE_OK
