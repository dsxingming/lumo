#!/bin/bash
cd /opt/lumo/buildroot
echo "=== IME-ish packages in tree ==="
for p in ibus fcitx fcitx5 uim scim anthy libpinyin sunpinyin hime gcin chewing \
         fuzzel grim slurp wl-clipboard libime opencc dbus dbus-glib \
         libinput wtype mako dunst rofi wofi; do
	if [ -d "package/$p" ]; then echo "  OK   $p"; fi
done
echo
echo "=== anything mentioning input method ==="
ls package | grep -iE 'ime|input|pinyin|ibus|fcitx|uim|anthy' || echo none
echo
echo "=== dbus / glib ==="
ls -d package/dbus package/glib 2>/dev/null
echo
echo "=== wayland extras ==="
ls package | grep -iE '^wl|wayland' | head -20
