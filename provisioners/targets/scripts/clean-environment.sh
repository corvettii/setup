#!/bin/sh
set -euo pipefail

echo "Cleaning environment..."

admin_credentials_file="$OS_INSTALLATION_ADMIN_CREDENTIALS_FILE"

stage3_file="$OS_INSTALLATION_STAGE3_FILE"
echo "Removing stage3 tarball..."
rm --verbose "$stage3_file"
echo "Finished: Removing stage3 tarball"

echo "Removing temporary admin credentials file..."
shred --remove --verbose "$admin_credentials_file"
echo "Finished: Removing temporary admin credentials file"

echo "Unmounting psuedo file systems..."
umount -l /mnt/gentoo/dev{/shm,/pts,}
echo "Finished: Unmounting psuedo file systems"

echo "Unmounting partitons..."
umount -R /mnt/gentoo
echo "Finished: Unmounting paritions"

echo "Finished: Cleaning environment"
