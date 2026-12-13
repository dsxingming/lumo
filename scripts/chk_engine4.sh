#!/bin/bash
cd /tmp/wlpinyin
sed -n '140,200p' rime_engine.c | cat -n
