#!/bin/bash
set -e
export DEBIAN_FRONTEND=noninteractive

echo "===== grub host tools ====="
apt-get install -y --no-install-recommends grub-pc-bin grub-efi-amd64-bin >/tmp/apt-grub.log 2>&1 \
  && echo "grub tools ok" || { tail -20 /tmp/apt-grub.log; }

echo "===== clone buildroot 2026.02.3 ====="
mkdir -p /opt/lumo
cd /opt/lumo
if [ ! -d buildroot/.git ]; then
  git clone --depth 1 --branch 2026.02.3 https://gitlab.com/buildroot.org/buildroot.git buildroot 2>&1 | tail -3
else
  echo "already cloned"
fi
cd /opt/lumo/buildroot
echo "version: $(git describe --tags 2>/dev/null || echo unknown)"
du -sh . 2>/dev/null

echo "===== x86_64 qemu configs ====="
ls configs | grep -i x86_64

echo "===== relevant packages present ====="
for p in sway foot swaybg seatd wlroots fuzzel grim slurp fcitx5 mesa3d libinput wayland-protocols wl-clipboard fontconfig noto dejavu-fonts; do
  if [ -d "package/$p" ]; then echo "  OK   $p"; else echo "  MISS $p"; fi
done

echo "===== mesa swrast symbols ====="
grep -nE '^\s*(config|bool|default|depends on)' package/mesa3d/Config.in | grep -iE 'swrast|llvm|gallium|pixman' | head -20

echo "===== sway version in tree ====="
grep -E 'SWAY_VERSION\s*=' package/sway/sway.mk 2>/dev/null | head -2
grep -E 'FOOT_VERSION\s*=' package/foot/foot.mk 2>/dev/null | head -2
grep -E 'MESA3D_VERSION\s*=' package/mesa3d/mesa3d.mk 2>/dev/null | head -2
grep -E 'WLROOTS_VERSION\s*=' package/wlroots/wlroots.mk 2>/dev/null | head -2
echo "CLONE_DONE"
