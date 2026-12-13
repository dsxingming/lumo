#!/bin/bash
cd /tmp/wlpinyin
echo "=== im_engine_update_context (commit text source) ==="
sed -n '33,80p' rime_engine.c
