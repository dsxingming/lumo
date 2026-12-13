#!/bin/bash
F=$(ls -d /opt/lumo/buildroot/output/build/foot-*/ 2>/dev/null | head -1)
echo "foot dir: $F"
echo "=== text-input / ime support in foot ==="
grep -rln "text_input\|text-input\|zwp_text_input" "$F" 2>/dev/null | head -10
echo
echo "=== changelog mentions ==="
grep -inE "input method|ime\b|text-input" "$F/CHANGELOG.md" 2>/dev/null | head -10
