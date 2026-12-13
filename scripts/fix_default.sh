#!/bin/bash
set -e
P=/opt/lumo/lumo-os/board/lumo/rootfs-overlay/usr/share/lumo/rime/default.yaml
python3 - "$P" <<'PY'
import sys, re
p = sys.argv[1]
s = open(p, encoding='utf-8').read()
# point the schema list at the simplified pinyin schema
s2 = re.sub(r"schema_list:\n(?:  - schema: .*\n)+",
            "schema_list:\n  - schema: luna_pinyin_simp\n", s, count=1)
assert s2 != s, "schema_list not replaced"
# a slightly larger page for the popup
s2 = s2.replace("page_size: 5", "page_size: 6", 1)
open(p, 'w', encoding='utf-8').write(s2)
print("schema_list updated")
PY
grep -A2 "^schema_list:" "$P"
grep -n "page_size" "$P"
