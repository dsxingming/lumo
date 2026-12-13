#!/bin/bash
for _ in $(seq 1 400); do
	[ -f /opt/lumo/build.done ] && break
	sleep 15
done
echo "===DONE==="
cat /opt/lumo/build.done 2>/dev/null
echo "===LOG-TAIL==="
tail -30 /opt/lumo/build2.log
echo "===IMAGES==="
ls -la /opt/lumo/buildroot/output/images/ 2>/dev/null
