#!/bin/sh
set -euo pipefail

echo "Preparing disks..."

echo "Preparing disk 1 (core)..."

echo "Partitioning..."
(printf "g\n"                                                    # create new gpt disk label
 printf "n\n1\n\n+${DISK_CORE_PARTITION_BOOT_SIZE_MIB}M\nt\n1\n" # new efi boot partition
 printf "n\n2\n\n\nt\n2\n19\n"                                   # new linux filesystem partition
 printf "p\nw\n"                                                 # print summary, write changes to disk
) | fdisk /dev/sda
echo "Finished: Partitioning"

echo "Formatting..."
mkfs.vfat -v -F32 /dev/sda1
mkfs.ext4 -v /dev/sda2
echo "Finished: Formatting"

echo "Mounting..."
mkdir --verbose --parents /mnt/gentoo
mount --verbose /dev/sda2 /mnt/gentoo
mkdir --verbose /mnt/gentoo/boot
mount --verbose /dev/sda1 /mnt/gentoo/boot
echo "Finished: Mounting"

echo "Finished: Preparing disk 1 (core)"

echo "Preparing disk 2 (app)..."

echo "Partitioning..."
(printf "g\n"                                              # create new gpt disk label
 printf "n\n1\n\n+${DISK_APP_PARTITION_OPT_SIZE_GIB}G\n\n" # new linux filesystem partition
 printf "n\n2\n\n\n\n"                                     # new linux filesystem partition
 printf "p\nw\n"                                           # print summary, write changes to disk
) | fdisk /dev/sdb
echo "Finished: Partitioning"

echo "Formatting..."
mkfs.ext4 -v /dev/sdb1
mkfs.ext4 -v /dev/sdb2
echo "Finished: Formatting"

echo "Mounting..."
mkdir --verbose /mnt/gentoo/opt
mount --verbose /dev/sdb1 /mnt/gentoo/opt
mkdir --verbose /mnt/gentoo/usr
mount --verbose /dev/sdb2 /mnt/gentoo/usr
echo "Finished: Mounting"

echo "Finished: Preparing disk 2 (app)"

echo "Preparing disk 3 (ephemeral)..."

echo "Partitioning..."
(printf "g\n"                                                     # create new gpt disk label
 printf "n\n1\n\n+${DISK_EPHEMERAL_PARTITION_SWAP_SIZE_GIB}G\n\n" # new linux filesystem partition
 printf "n\n2\n\n\n\n\n"                                          # new linux filesystem partition
 printf "p\nw\n"                                                  # print summary, write changes to disk
) | fdisk /dev/sdc
echo "Finished: Partitioning"

echo "Formatting..."
mkswap --verbose /dev/sdc1
mkfs.ext4 -v /dev/sdc2
echo "Finished: Formatting"

echo "Mounting..."
swapon --verbose /dev/sdc1
echo "Deferred mount /var/tmp"
echo "Finished: Mounting"

echo "Finished: Preparing disk 3 (ephemeral)"

echo "Preparing disk 4 (variable)..."

echo "Partitioning..."
(printf "g\n"          # create new gpt disk label
 printf "n\n1\n\n\n\n" # new linux filesystem partition
 printf "p\nw\n"       # print summary, write changes to disk
) | fdisk /dev/sdd
echo "Finished: Partitioning"

echo "Formatting..."
mkfs.ext4 -v /dev/sdd1
echo "Finished: Formatting"

echo "Mounting..."
mkdir --verbose /mnt/gentoo/var
mount --verbose /dev/sdd1 /mnt/gentoo/var
echo "Mounting /var/tmp (was deferred)"
mkdir --verbose /mnt/gentoo/var/tmp
mount --verbose /dev/sdc2 /mnt/gentoo/var/tmp
echo "Finished: Mounting"

echo "Finished: Preparing disk 4 (variable)"

echo "Preparing disk 5 (user)..."

echo "Partitioning..."
(printf "g\n"          # create new gpt disk label
 printf "n\n1\n\n\n\n" # new linux filesystem partition
 printf "p\nw\n"       # print summary, write changes to disk
) | fdisk /dev/sde
echo "Finished: Partitioning"

echo "Formatting..."
mkfs.ext4 -v /dev/sde1
echo "Finished: Formatting"

echo "Mounting..."
mkdir --verbose /mnt/gentoo/home
mount --verbose /dev/sde1 /mnt/gentoo/home
echo "Finished: Mounting"

echo "Finished: Preparing disk 5 (user)"

echo "Finished: Preparing disks"
