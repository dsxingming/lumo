echo "=== popt in config ==="
grep -i popt /opt/lumo/buildroot/.config || echo "no popt symbol"
echo "=== gptfdisk sgdik build log ==="
grep -iE "sgdisk|popt" /opt/lumo/buildroot/output/build/gptfdisk-*/build.log 2>/dev/null | tail -5
echo "=== target has gdisk only? ==="
ls -la /opt/lumo/buildroot/output/target/usr/sbin/ | head