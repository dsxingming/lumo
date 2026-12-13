#!/bin/bash
# force target reinstall + image regeneration (no recompilation)
set -e
cd /opt/lumo/buildroot
export BR2_EXTERNAL=/opt/lumo/lumo-os
export FORCE_UNSAFE_CONFIGURE=1

rm -rf output/target
rm -rf output/images
rm -f output/build/*/.stamp_target_installed
rm -f output/build/*/.stamp_staging_installed
rm -f output/build/.root output/build/.fakeroot
mkdir -p output/images

make -j2 >/tmp/regen.log 2>&1 || { echo "MAKE FAILED"; tail -25 /tmp/regen.log; exit 1; }
echo "make rc=0"
ls -la output/images/
