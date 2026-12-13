#!/bin/bash
chmod +x /opt/lumo/build.sh
rm -f /opt/lumo/build.done
setsid nohup bash /opt/lumo/build.sh > /opt/lumo/build.log 2>&1 < /dev/null &
sleep 2
echo RELAUNCHED
