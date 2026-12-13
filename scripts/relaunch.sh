#!/bin/bash
cd /opt/lumo/buildroot
export BR2_EXTERNAL=/opt/lumo/lumo-os
make -s lumo_x86_64_defconfig || exit 1
grep -E '^BR2_LINUX_KERNEL_NEEDS_HOST_LIBELF=|^BR2_TOOLCHAIN_BUILDROOT_LIBC=|^BR2_KERNEL_HEADERS_6_18=' .config
echo "--- relaunch build (incremental) ---"
rm -f /opt/lumo/build.done
setsid nohup bash /opt/lumo/build.sh > /opt/lumo/build2.log 2>&1 < /dev/null &
sleep 2
echo RELAUNCHED
