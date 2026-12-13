T=/opt/lumo/buildroot/output/target
echo "=== dosfstools binaries ==="
ls -la $T/usr/sbin/ $T/sbin/ 2>/dev/null | grep -iE "mkfs|fat|dosfs" | head -10
echo "=== gptfdisk binaries ==="
find $T -name "*gdisk*" -o -name "sgdisk" 2>/dev/null | head
echo "=== parted ==="
ls -la $T/usr/sbin/parted 2>/dev/null
echo "=== gptfdisk package install dir ==="
grep -nE "INSTALL|SGDISK|bin" /opt/lumo/buildroot/package/gptfdisk/gptfdisk.mk 2>/dev/null | head -10