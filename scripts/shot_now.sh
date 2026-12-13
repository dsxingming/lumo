#!/bin/bash
printf 'screendump %s.ppm\n' /opt/lumo/shots/now | timeout 10 socat - UNIX-CONNECT:/tmp/lumo-mon.sock >/dev/null 2>&1
sleep 1
convert /opt/lumo/shots/now.ppm /opt/lumo/shots/now.png 2>/dev/null && echo "shot ok"