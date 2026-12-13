#!/bin/bash
# Lumo build server provisioning
set -e
export DEBIAN_FRONTEND=noninteractive

echo "===== apt update ====="
apt-get update -y >/tmp/apt-update.log 2>&1 || { tail -20 /tmp/apt-update.log; exit 1; }

echo "===== apt install build deps ====="
apt-get install -y --no-install-recommends \
  build-essential bc bison flex libssl-dev cpio rsync unzip file wget curl \
  git python3 perl patch libncurses-dev xorriso dosfstools mtools gdisk parted \
  autoconf automake libtool pkg-config zstd xz-utils gettext texinfo \
  squashfs-tools qemu-system-x86 qemu-utils ovmf imagemagick \
  >/tmp/apt-install.log 2>&1 || { tail -40 /tmp/apt-install.log; exit 1; }

echo "===== swap ====="
if [ ! -f /swapfile ]; then
  fallocate -l 8G /swapfile && chmod 600 /swapfile && mkswap /swapfile >/dev/null && swapon /swapfile
  grep -q '^/swapfile' /etc/fstab || echo '/swapfile none swap sw 0 0' >> /etc/fstab
  echo "swap 8G created"
else
  echo "swap exists"
fi

mkdir -p /opt/lumo
echo "===== versions ====="
gcc --version | head -1
bison --version | head -1
flex --version
xorriso --version 2>&1 | head -1
git --version
free -m
nproc
echo "SETUP_DONE"
