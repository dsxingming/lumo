#!/bin/bash
cd /opt/lumo/buildroot
echo "===== sway.mk deps ====="
grep -nE 'DEPENDENCIES|CONF_OPTS|SYSTEMD|ELOGIND|DBUS|SEAT|LIBSEAT' package/sway/sway.mk

echo
echo "===== wlroots deps ====="
head -25 package/wlroots/Config.in
echo "--- mk ---"
grep -nE 'DEPENDENCIES|CONF_OPTS' package/wlroots/wlroots.mk | head -20

echo
echo "===== compositors available ====="
ls package | grep -iE 'cage|labwc|wayfire|weston|river|hikari|dwl|niri|hypr|sway|kiosk|miracle'

echo
echo "===== elogind / systemd / dbus packages ====="
for p in elogind systemd dbus dbus-broker libsystemd; do
  [ -d "package/$p" ] && echo "  OK   $p" || echo "  MISS $p"
done

echo
echo "===== musl + systemd compat ====="
grep -nE 'depends on|comment' package/systemd/Config.in | head -12

echo
echo "===== seatd ====="
head -20 package/seatd/Config.in
