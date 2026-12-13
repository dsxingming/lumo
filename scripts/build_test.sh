#!/bin/bash
set -e
chmod +x /opt/lumo/lumo-os/board/lumo/*.sh
mkdir -p /opt/lumo/buildroot/output/target/lib/modules
cd /opt/lumo/buildroot
export BR2_EXTERNAL=/opt/lumo/lumo-os
export FORCE_UNSAFE_CONFIGURE=1
make -j2 >/tmp/rb.log 2>&1 || { echo "MAKE FAILED"; tail -20 /tmp/rb.log; exit 1; }
echo "make rc=0"
ls -la output/images/lumo.iso
bash /opt/lumo/qemu_test.sh /opt/lumo/buildroot/output/images/lumo.iso 40 Nehalem 2>&1 | tail -14
