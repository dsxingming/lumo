#!/bin/bash
cd /tmp/wlpinyin
echo "=== last commits ==="
git log --oneline -5 --date=short --pretty="%ad %s" 2>/dev/null
echo
echo "=== librime API usage ==="
grep -nE "rime_api|RimeApi|RimeSessionId|select_schema|RimeTraits" rime_engine.c | head -15
echo
echo "=== pliers last commits ==="
cd /tmp/pliers
git log --oneline -5 --date=short --pretty="%ad %s" 2>/dev/null
echo
echo "=== buildroot rust package? ==="
ls -d /opt/lumo/buildroot/package/rust* 2>/dev/null || echo "no rust package"
