#!/bin/bash
cd /tmp/wlpinyin
cp rime_engine.c /tmp/rime_engine.c.orig
python3 - <<'PY'
import re
p = '/tmp/wlpinyin/rime_engine.c'
src = open(p).read()
anchor = "\tapi->free_schema_list(&schemas);\n\n\treturn engine;"
new = ("\tapi->free_schema_list(&schemas);\n\n"
       "\t/* Lumo OS: start in Chinese mode. Rime defaults to ASCII\n"
       "\t * pass-through in some setups, which makes the first thing a\n"
       "\t * user types come out as latin letters. */\n"
       "\tapi->set_option(engine->sess, \"ascii_mode\", false);\n\n"
       "\treturn engine;")
assert anchor in src, "anchor not found"
open(p, 'w').write(src.replace(anchor, new, 1))
print("patched")
PY
diff -u /tmp/rime_engine.c.orig rime_engine.c | sed -e '1s|.*|--- a/rime_engine.c|' -e '2s|.*|+++ b/rime_engine.c|'
