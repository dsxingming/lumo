#!/bin/bash
set -e
P=$(ls -d /opt/lumo/buildroot/output/build/wlpinyin-*/ | head -1)
echo "dir: $P"
python3 - "$P" <<'PY'
import sys
d = sys.argv[1]
p = d + '/rime_engine.c'
src = open(p).read()
old = "\tbool handled = engine->api->process_key(engine->sess, keycode, mods);"
new = ("\tbool handled = engine->api->process_key(engine->sess, keycode, mods);\n"
       "\twlpinyin_dbg(\"PROBE process_key sym=%x mods=%x handled=%d ascii=%d sess=%lu\",\n"
       "\t\t\t\t(unsigned)keycode, (unsigned)mods, (int)handled,\n"
       "\t\t\t\t(int)engine->api->get_option(engine->sess, \"ascii_mode\"),\n"
       "\t\t\t\t(unsigned long)engine->sess);")
assert old in src, "anchor missing"
open(p, 'w').write(src.replace(old, new, 1))
print("probe added")
PY
cd /opt/lumo/buildroot
export BR2_EXTERNAL=/opt/lumo/lumo-os FORCE_UNSAFE_CONFIGURE=1
touch "$P/.stamp_built" 2>/dev/null || true
rm -f "$P/.stamp_built" "$P/.stamp_target_installed"
make -j2 wlpinyin 2>&1 | tail -5
