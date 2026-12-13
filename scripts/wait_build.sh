#!/bin/bash
# wait for the build to finish, then dump the result
for _ in $(seq 1 320); do
	[ -f /opt/lumo/build.done ] && break
	sleep 15
done
echo "===DONE==="
cat /opt/lumo/build.done 2>/dev/null
echo "===LOG-TAIL==="
tail -25 /opt/lumo/build.log
echo "===IMAGES==="
ls -la /opt/lumo/buildroot/output/images/ 2>/dev/null
