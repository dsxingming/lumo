#!/bin/bash
cd /opt/lumo/buildroot
echo "===== qemu_x86_64_defconfig ====="
grep -vE '^\s*#|^\s*$' configs/qemu_x86_64_defconfig | head -40

echo
echo "===== package/sway/Config.in ====="
cat package/sway/Config.in | head -40

echo
echo "===== package/foot/Config.in ====="
cat package/foot/Config.in | head -30

echo
echo "===== mesa swrast/egl sections ====="
sed -n '95,130p;180,260p' package/mesa3d/Config.in

echo
echo "===== font-ish packages ====="
ls package | grep -iE 'font|ttf|noto|dejavu|liberation|wqy|arphic|cjk|emoji'

echo
echo "===== wayland related ====="
ls package | grep -iE '^wayland|^wlroots|^xwayland|^libxkb|xkeyboard|^xdg|^pixman|^libdrm'
