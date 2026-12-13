#!/bin/bash
for _ in $(seq 1 240); do
	[ -f /opt/lumo/build.done ] && break
	sleep 15
done
echo "===RESULT==="
cat /opt/lumo/build.done 2>/dev/null || echo "TIMED OUT"
echo "===ERRORS==="
grep -nE "make.*\*\*\*|Error [0-9]+$|404" /opt/lumo/inc.log 2>/dev/null | tail -8
echo "===TAIL==="
tail -6 /opt/lumo/inc.log | cut -c1-160
echo "===IMAGES==="
ls -la /opt/lumo/buildroot/output/images/ 2>/dev/null
