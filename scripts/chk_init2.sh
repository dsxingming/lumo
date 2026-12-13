#!/bin/bash
echo "=== source init (board) ==="
grep -n "now that /run" /opt/lumo/lumo-os/board/lumo/initramfs/init || echo "SOURCE IS OLD"
echo "=== init inside initrd.img ==="
rm -rf /tmp/irc2 && mkdir -p /tmp/irc2
cd /tmp/irc2 && gzip -dc /opt/lumo/buildroot/output/images/initrd.img | cpio -idm --quiet 2>/dev/null
grep -n "now that /run" /tmp/irc2/init || echo "INITRD HAS OLD INIT"
echo "=== timestamps ==="
ls -la /opt/lumo/buildroot/output/images/initrd.img /opt/lumo/buildroot/output/images/lumo.iso /opt/lumo/lumo-os/board/lumo/initramfs/init
echo "=== rerun postimage verbosely ==="
bash /opt/lumo/rerun_postimage.sh
