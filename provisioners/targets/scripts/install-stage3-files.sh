#!/bin/sh
set -euo pipefail

echo "Installing stage3 files..."

stage3_file="$OS_INSTALLATION_STAGE3_FILE"

cd /mnt/gentoo
tar xpvf "$stage3_file" --xattrs-include='*.*' --numeric-owner

rm "$stage3_file"

echo "Finished: Installing stage3 files"
