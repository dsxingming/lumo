#!/bin/bash
set -u
bash /opt/lumo/install_test2.sh 2>&1 | grep -E "RESULT|efi_ok|install ok|failed" | tail -4
echo "########## UEFI boot of the INSTALLED system ##########"
bash /opt/lumo/uefi_boot.sh 2>&1 | tail -10
