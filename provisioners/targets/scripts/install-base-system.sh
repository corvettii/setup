#!/bin/sh
set -euo pipefail

if [ "$(stat -c %d:%i /)" == "$(stat -c %d:%i /proc/1/root/. 2>/dev/null)" ]; then
    echo "Chrooting into /mnt/gentoo..."
    cp --verbose "$0" "/mnt/gentoo/$0"
    chroot /mnt/gentoo $0
    echo "Finished: Chrooting into /mnt/gentoo"
else

echo "Installing base system..."

admin_credentials_file="${OS_INSTALLATION_ADMIN_CREDENTIALS_FILE}"
machine_name="${MACHINE_NAME}"
user=${NEW_USER}
user_id=${NEW_USER_ID}

echo "Updating CA certificates"
update-ca-certificates --verbose
echo "Finished: Updating CA certificates"

echo "Getting network ip/route info..."
ip -details address show
ip -details link show
ip -details route show
curl --no-progress-meter https://ifconfig.me/
echo "Finished: Getting network ip/route info"

echo "Merging files via rsync..."
emerge-webrsync --verbose
emerge --verbose --sync
echo "Finished: Merging files via rsync"

echo "Selecting system profile..."
eselect profile list
profile=$(eselect profile list | grep '] \+default/linux/arm64/[1-9][0-9]\+\.[0-9]\+ (stable)' | sed -E 's/ *\[([0-9]+)\].*$/\1/' | tail -1)
eselect profile set "$profile"
eselect profile show
echo "Finished: Selecting system profile"

echo "Installing kernel sources..."
emerge --verbose sys-kernel/gentoo-sources
eselect kernel list
eselect kernel set 1
eselect kernel show
echo "Finished: Installing kernel sources"

echo "Rebuilding gcc with jit support..."
emerge --verbose --oneshot sys-devel/gcc
eselect gcc list
gcc=$(eselect gcc list | tail -1 | sed -E 's/ *\[([0-9]+)\].*$/\1/')
eselect gcc set $gcc
source /etc/profile
eselect gcc show
echo "Finished: Rebuilding gcc with jit support"

echo "Updating @world set..."
emerge --verbose --info
emerge --verbose --tree --update --deep --newuse @world
emerge --verbose --depclean --deep
echo "Finished: Updating @world set"

echo "Selecting emacs default editor..."
eselect editor list
emacs=$(eselect editor list | grep emacs | sed -E 's/ *\[([0-9]+)\].*$/\1/')
eselect editor set $emacs
source /etc/profile
eselect editor show
echo "Finished: Selecting emacs default editor"

echo "Backing up sudoers & sshd configs..."
cp --verbose /etc/sudoers /etc/sudoers.bak
cp --verbose /etc/sshd/sshd_config /etc/sshd/sshd_config.bak
echo "Finished: Backing up sudoers & sshd configs"

echo "Updating /etc configs..."
etc-update --verbose --automode -5
echo "Finished: Updating /etc configs"

echo "Restoring sudoers & sshd configs..."
cp --verbose /etc/sudoers.bak /etc/sudoers
cp --verbose /etc/sshd/sshd_config.bak /etc/sshd/sshd_config
echo "Finished: Restoring sudoers & sshd configs"

echo "Setting timezone & locale info..."
rm /etc/localtime || true
echo "America/New_York" > /etc/timezone
emerge --config sys-libs/timezone-data
locale-gen
env-update
source /etc/profile
echo "Finished: Setting timezone & locale info"

echo "Building & installing kernel..."
cd /usr/src/linux
cp --verbose ../kernel.config .config
make olddefconfig
make
make modules_install
make install
cd -
echo "Finished: Building & installing kernel"

echo "Adding initramfs boot image..."
dracut --verbose --force --kver=$(basename $(realpath /usr/src/linux) | sed 's/^linux-//')
echo "Finished: Adding initramfs boot image"

echo "Configuring bootloader..."
grub-install --target=arm64-efi --efi-directory=/boot --removable
grub-mkconfig -o /boot/grub/grub.cfg
echo "Finished: Configuring bootloader"

echo "Configuring network..."
echo "$machine_name" > /etc/hostname
rc-update add dhcpcd default
echo "Finished: Configuring network"

echo "Configuring syslog..."
rc-update add syslog-ng default
# need to configure syslog-ng
#echo "Finished: Configuring syslog"

echo "Configuring dbus..."
rc-update add dbus default
echo "Finished: Configuring dbus"

echo "Configuring elogind..."
rc-update add elogind boot
echo "Finished: Configuring elogind"

echo "Setting root password..."
chpasswd <"$admin_credentials_file"
echo "Finished: Setting root password"

echo "Adding group sudo..."
groupadd sudo
echo "Finished: Adding group sudo"

echo "Creating main user..."
useradd --no-create-home --shell /bin/zsh --groups audio,cdrom,docker,sudo,video --uid $user_id $user
echo "Finished: Creating main user"

echo "Disabling bluetooth in inittab..."
sed -i 's/^\(.*\sttyAMA0\s.*\)$/#\1/' /etc/inittab
echo "Finished: Disabling bluetooth in inittab"

echo "Finished: Installing base system"

fi
