T=/opt/lumo/buildroot/output/target
echo "=== bundled grub tools ==="
ls -la $T/usr/lib/lumo/grub/bin/ 2>/dev/null
echo "=== bundled libs ==="
ls $T/usr/lib/lumo/grub/lib/ 2>/dev/null | head
echo "=== grub modules ==="
du -sh $T/usr/lib/grub/* 2>/dev/null