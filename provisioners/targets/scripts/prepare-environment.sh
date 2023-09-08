#!/bin/sh
set -euo pipefail

echo "Preparing environment..."

echo "Copying config files..."
mkdir --verbose --parents /mnt/gentoo/etc/portage/repos.conf
cp --verbose /mnt/gentoo/usr/share/portage/config/repos.conf /mnt/gentoo/etc/portage/repos.conf/gentoo.conf
cp --verbose --dereference /etc/resolv.conf /mnt/gentoo/etc/
echo "Finished: Copying config files"

echo "Creating cdrom mount point..."
mkdir --verbose /mnt/gentoo/mnt/cdrom
echo "Finished: Creating cdrom mount point"

echo "Mounting pseudo devices..."
mount --verbose --types proc /proc /mnt/gentoo/proc
mount --verbose --rbind /sys /mnt/gentoo/sys
mount --verbose --make-rslave /mnt/gentoo/sys
mount --verbose --rbind /dev /mnt/gentoo/dev
mount --verbose --make-rslave /mnt/gentoo/dev
mount --verbose --bind /run /mnt/gentoo/run
mount --verbose --make-slave /mnt/gentoo/run
mount --verbose --types tmpfs tmpfs /mnt/gentoo/tmp
mount
echo "Finished: Mounting pseudo devices"

echo "Finished: Preparing environment"
