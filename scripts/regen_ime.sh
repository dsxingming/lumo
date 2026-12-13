#!/bin/bash
bash /opt/lumo/fast_regen.sh 2>&1 | grep -E "lumo:|regen ok" | tail -5
bash /opt/lumo/ime_final2.sh 2>&1 | tail -14
