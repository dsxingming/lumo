#!/bin/bash
cd /tmp
for repo in CyrilSLi/diacritik rano-oss/pinyinwl codethare/pinyin-wl xdavidwu/wlchewing noctilane/easime; do
  name=$(basename "$repo")
  echo "################ $repo ################"
  rm -rf "$name"
  git clone --depth 1 "https://github.com/$repo.git" "$name" -q 2>/dev/null || { echo "  clone failed"; continue; }
  cd "$name"
  echo "  last commit: $(git log -1 --date=short --pretty='%ad %s' 2>/dev/null | cut -c1-70)"
  echo "  size: $(du -sh . 2>/dev/null | cut -f1)"
  echo "  license: $(ls LICENSE* COPYING* 2>/dev/null | tr '\n' ' ')"
  echo "  files: $(ls | tr '\n' ' ' | cut -c1-140)"
  # main language by file extension
  echo "  langs: $(ls *.c *.cc *.cpp *.rs *.py *.go 2>/dev/null | sed 's/.*\.//' | sort -u | tr '\n' ' ')"
  if [ -f README.md ]; then
    echo "  --- README head ---"
    head -12 README.md | sed 's/^/    /'
  fi
  cd /tmp
  echo
done
