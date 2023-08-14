#!/bin/sh
set -euo pipefail

echo "Cleaning environment..."

creds_file="$OS_INSTALLATION_CREDS_FILE"
stage3_file="$OS_INSTALLATION_STAGE3_FILE"

echo "Unmounting psuedo file systems..."
umount -l /mnt/gentoo/dev{/shm,/pts,}
echo "Finished: Unmounting psuedo file systems"

echo "Unmounting partitons..."
umount -R /mnt/gentoo
echo "Finished: Unmounting paritions"

echo "Removing stage3 tarball..."
rm --verbose "$stage3_file"
echo "Finished: Removing stage3 tarball"

echo "Removing temporary credentials file..."
rm --verbose "$creds_file"
echo "Finished: Removing temporary credentials file"

echo "Finished: Cleaning environment"
