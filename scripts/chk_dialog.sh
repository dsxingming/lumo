#!/bin/bash
cd /opt/lumo/buildroot
echo "=== dialog Config.in ==="
cat package/dialog/Config.in
echo "=== dialog.mk deps ==="
grep -nE "DEPENDENCIES|CONF_OPTS|NCURSES|SLANG" package/dialog/dialog.mk
echo "=== current config ==="
grep -E "^BR2_PACKAGE_NCURSES|^BR2_PACKAGE_SLANG|^BR2_PACKAGE_DIALOG" .config
