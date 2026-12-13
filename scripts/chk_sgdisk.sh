cd /opt/lumo/buildroot
echo "=== gptfdisk config symbols ==="
grep -E "^BR2_PACKAGE_GPTFDISK" .config
grep -n "SGDISK" package/gptfdisk/Config.in | head
echo "=== popt present? ==="
ls -d package/popt 2>/dev/null && grep -E "^# BR2_PACKAGE_POPT" .config || echo "no popt pkg"
echo "=== installer script lines 38-50 ==="
sed -n '38,50p' /opt/lumo/lumo-os/board/lumo/rootfs-overlay/usr/bin/lumo-install