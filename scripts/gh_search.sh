#!/bin/bash
# enumerate GitHub repos related to wayland input methods + pinyin
q() {
  echo "########## QUERY: $1 ##########"
  curl -s -H "Accept: application/vnd.github+json" \
    --data-urlencode "q=$1" -G "https://api.github.com/search/repositories" \
    -d "sort=stars" -d "per_page=8" \
  | python3 -c '
import sys, json
try:
    d = json.load(sys.stdin)
except Exception as e:
    print("parse error", e); sys.exit()
if "items" not in d:
    print("API:", d.get("message", d)); sys.exit()
for it in d["items"]:
    lic = (it.get("license") or {}).get("spdx_id", "?")
    print("%-28s %-14s %5d  %s" % (it["full_name"][:28], lic, it["stargazers_count"], (it.get("description") or "")[:70]))
'
  echo
}

q "pinyin wayland"
q "input method wayland chinese"
q "ime wayland rust"
q "chinese input method wayland ime"
