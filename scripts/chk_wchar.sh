cd /opt/lumo/buildroot
echo "=== ncurses wchar symbol ==="
grep -n "WCHAR" package/ncurses/Config.in | head -5
grep -E "^BR2_PACKAGE_NCURSES" .config
echo "=== target ncurses libs ==="
ls /opt/lumo/buildroot/output/target/usr/lib/libncurses* 2>/dev/null
echo "=== locales in target ==="
ls /opt/lumo/buildroot/output/target/usr/lib/locale/ 2>/dev/null | head
echo "=== locale archive ==="
ls -la /opt/lumo/buildroot/output/target/usr/lib/locale/locale-archive 2>/dev/null