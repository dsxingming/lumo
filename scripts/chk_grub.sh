cd /opt/lumo/buildroot
echo "=== grub related packages ==="
ls package | grep -i grub
echo "=== host grub modules present (from ISO build) ==="
ls -d /usr/lib/grub/* 2>/dev/null
du -sh /usr/lib/grub/* 2>/dev/null
echo "=== unsquashfs available on host? ==="
which unsquashfs mksquashfs