T=/opt/lumo/buildroot/output/target
echo "=== installer tools in target ==="
for b in sgdisk dialog mkfs.vfat mkfs.ext4 blkid partprobe; do
  p=""
  for d in /usr/sbin /usr/bin /sbin /bin; do
    [ -x "$T$d/$b" ] && p="$T$d/$b"
  done
  echo "$b -> ${p:-MISSING}"
done
echo "=== config symbols ==="
cd /opt/lumo/buildroot
grep -E "^BR2_PACKAGE_(DIALOG|GPTFDISK|DOSFSTOOLS|E2FSPROGS|PARTED)=" .config