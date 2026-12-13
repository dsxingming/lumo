#!/bin/bash
K=/opt/lumo/buildroot/output/build/linux-6.18.7/.config
grep -E "^CONFIG_EFI_PARTITION|^CONFIG_MSDOS_PARTITION|^CONFIG_PARTITION_ADVANCED|^CONFIG_BLK_DEV_SR|^CONFIG_VIRTIO_BLK|^CONFIG_BLK_DEV_SD|^CONFIG_EFI=" "$K"
echo "--- not set lines ---"
grep -E "EFI_PARTITION is not set|MSDOS_PARTITION is not set" "$K"
