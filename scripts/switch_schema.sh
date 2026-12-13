#!/bin/bash
set -e
P=/opt/lumo/lumo-os/board/lumo/rootfs-overlay/usr/share/lumo/rime/default.yaml
python3 - "$P" <<'PY'
import sys
p = sys.argv[1]
s = open(p, encoding='utf-8').read()
s = s.replace("  - schema: luna_pinyin_simp\n", "  - schema: luna_pinyin\n", 1)
open(p, 'w', encoding='utf-8').write(s)
print("switched to luna_pinyin (traditional)")
PY
grep -A2 "^schema_list:" "$P"
