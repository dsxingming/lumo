#!/bin/bash
echo "=== fuzzel meson_options.txt ==="
cat /opt/lumo/buildroot/output/build/fuzzel-1.11.0/meson_options.txt 2>/dev/null | head -40
