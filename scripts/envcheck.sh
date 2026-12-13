#!/bin/bash
echo "===== OS ====="
grep PRETTY_NAME /etc/os-release
uname -m
uname -r
echo "===== CPU ====="
nproc
lscpu | grep -E 'Model name|Thread|Core|Socket' | head -6
echo "===== MEM MB ====="
free -m
echo "===== DISK ====="
df -h / /tmp
echo "===== SWAP ====="
swapon --show | head -3
echo "===== NET kernel.org ====="
curl -sL -o /dev/null -w 'cdn.kernel.org HTTP %{http_code} in %{time_total}s\n' --max-time 20 https://cdn.kernel.org/pub/linux/kernel/v6.x/
echo "===== NET speed (20MB range) ====="
curl -sL -o /dev/null -w 'speed %{speed_download} B/s | got %{size_download} B in %{time_total}s\n' --max-time 25 -r 0-20000000 https://cdn.kernel.org/pub/linux/kernel/v6.x/linux-6.12.tar.xz
echo "===== TOOLS ====="
for t in gcc make git python3 bc bison flex cpio rsync unzip xorriso; do
  printf '%-10s ' "$t"
  command -v "$t" >/dev/null 2>&1 && echo ok || echo MISSING
done
echo "===== END ====="
