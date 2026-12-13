#!/bin/bash
cd /opt/lumo/buildroot
grep -E '^BR2_PACKAGE_SWAY_LUMO|^BR2_PACKAGE_HAS_UDEV=|^BR2_PACKAGE_EUDEV=|^BR2_PACKAGE_WLROOTS=|^BR2_PACKAGE_SEATD' .config
echo "--- comment lines mentioning sway ---"
grep -i 'sway needs' .config || true
