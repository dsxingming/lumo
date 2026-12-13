T=/opt/lumo/buildroot/output/target
echo "=== grub payload tree ==="
ls -la $T/usr/lib/grub/ | head -5
echo "--- dirs ---"
ls -d $T/usr/lib/grub/*/ 2>/dev/null
echo "--- bin ---"
ls -la $T/usr/lib/lumo/grub/bin/ 2>/dev/null
echo "--- lib ---"
ls $T/usr/lib/lumo/grub/lib/ 2>/dev/null