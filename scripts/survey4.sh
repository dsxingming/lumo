#!/bin/bash
cd /opt/lumo/buildroot
echo "===== full package/sway/sway.mk ====="
cat package/sway/sway.mk
echo
echo "===== package/sway/Config.in (rest) ====="
sed -n '40,120p' package/sway/Config.in
echo
echo "===== wlroots Config.in (rest) ====="
sed -n '25,80p' package/wlroots/Config.in
