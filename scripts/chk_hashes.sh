#!/bin/bash
cd /tmp/wlpinyin && echo "wlpinyin: $(git rev-parse HEAD)"
cd /tmp/rimestack/rime-luna-pinyin-master 2>/dev/null && echo "(luna data unpacked)"
cd /tmp && rm -rf luna-repo && git clone -q --depth 1 https://github.com/rime/rime-luna-pinyin.git luna-repo 2>/dev/null && cd luna-repo && echo "luna:     $(git rev-parse HEAD)"
echo "--- luna files ---"
ls /tmp/rimestack/rime-luna-pinyin-master | head -20
echo "--- schema requires ---"
grep -nE "schema_id|dependencies|name:" /tmp/rimestack/rime-luna-pinyin-master/luna_pinyin.schema.yaml | head -8
