#!/bin/bash
D=/opt/lumo/buildroot/output/build/librime-1.11.2
echo "=== librime data/minimal contents ==="
ls -la "$D/data/minimal/" 2>/dev/null
echo
echo "=== data dir top ==="
ls "$D/data/" 2>/dev/null
echo
echo "=== symbols.yaml head ==="
head -12 "$D/data/minimal/symbols.yaml" 2>/dev/null
