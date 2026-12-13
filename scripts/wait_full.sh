#!/bin/bash
for _ in $(seq 1 400); do
	[ -f /opt/lumo/build.done ] && break
	sleep 15
done
echo "===DONE==="
cat /opt/lumo/build.done 2>/dev/null
echo "===ERRORS==="
grep -nE "Error [0-9]+$|make.*\*\*\*" /opt/lumo/full.log | tail -10
echo "===TAIL==="
tail -20 /opt/lumo/full.log
echo "===IMAGES==="
ls -la /opt/lumo/buildroot/output/images/ 2>/dev/null
