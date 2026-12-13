#!/bin/bash
echo "=== make errors ==="
grep -nE "Error [0-9]+$|make.*\*\*\*" /opt/lumo/build.log | tail -15
echo
echo "=== compile errors ==="
grep -nE "error:|Error [0-9]|undefined reference" /opt/lumo/build.log | tail -25
echo
echo "=== last 40 lines ==="
tail -40 /opt/lumo/build.log
