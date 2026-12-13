#!/bin/bash
echo "--- last log line ---"
tail -1 /opt/lumo/inc.log | cut -c1-100
echo "--- current package ---"
ls -t /opt/lumo/buildroot/output/build | head -2
echo "--- images ---"
ls -la /opt/lumo/buildroot/output/images/ 2>/dev/null
echo "--- obj count in kernel tree ---"
find /opt/lumo/buildroot/output/build/linux-*/ -name '*.o' 2>/dev/null | wc -l
date
