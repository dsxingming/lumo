#!/bin/bash
for _ in $(seq 1 720); do
	[ -f /opt/lumo/build.done ] && break
	sleep 15
done
echo "===RESULT==="
cat /opt/lumo/build.done 2>/dev/null || echo "TIMED OUT STILL BUILDING"
echo "===STAGE==="
ls -t /opt/lumo/buildroot/output/build 2>/dev/null | head -2
echo "===ERRORS==="
grep -nE "make.*\*\*\*|Error [0-9]+$" /opt/lumo/full.log 2>/dev/null | tail -8
echo "===IMAGES==="
ls -la /opt/lumo/buildroot/output/images/ 2>/dev/null
