#!/bin/sh
set -euo pipefail

if [ "$(stat -c %d:%i /)" == "$(stat -c %d:%i /proc/1/root/. 2>/dev/null)" ]; then
    echo "Chrooting into /mnt/gentoo..."
    cp --verbose "$0" "/mnt/gentoo/$0"
    chroot /mnt/gentoo $0
    echo "Finished: Chrooting into /mnt/gentoo"
else
    echo "Installing base system..."

    #echo "Merging files via rsync..."
    #emerge-webrsync --verbose
    #emerge --verbose --sync
    #echo "Finished: Merging files via rsync"

    cat /etc/portage/make.conf

    #echo "Finished: Installing base system"
fi
