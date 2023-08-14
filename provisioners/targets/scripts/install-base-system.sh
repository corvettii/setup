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

    #echo "Installing jq helper..."
    #curl --no-progress-meter --location --output /usr/bin/jq https://github.com/stedolan/jq/releases/download/jq-1.6/jq-linux64
    #chmod +x /usr/bin/jq
    #curl --no-progress-meter --location --remote-name https://github.com/jqlang/jq/releases/download/jq-1.6/jq-1.6.tar.gz
    #tar -xf jq-1.6.tar.gz
    #(cd jq-1.6 && ./configure && make && make install)
    #emerge jq
    #echo "Finished: Installing jq helper"

    #echo "Changing default route to use alt device..."
    #ip -details link show
    #device=$(ip -json link show | jq -r '.[] | select(.link_type | test("^ether")) | .ifname' | tail -1)

    ip -details route show
    #rc-service  "net.$device" start
    ip -details link show
    ip -details route show

    #via=$(ip -json route show | jq -r ".[] | select(.dev | test(\"^$device$\")) | select(.dst | test(\"^default$\")) | .gateway" | head -1)
    #ip -details route add default via "$via" dev "$device"
    curl --no-progress-meter https://ifconfig.me/
    echo
    #echo "Finished: Changing default route to use alt device '$device' via '$via'"

    echo "Merging files via rsync..."
    emerge-webrsync --verbose
    emerge --verbose --sync
    echo "Finished: Merging files via rsync"

    echo "Selecting system profile..."
    eselect profile list
    profile=$(eselect profile list | grep '] \+default/linux/arm64/[1-9][0-9]\+\.[0-9] (stable)' | sed -E 's/ *\[([0-9]+)\].*$/\1/')
    eselect profile set "$profile"
    eselect profile show
    echo "Finished: Selecting system profile"

    echo "Updating @world set..."
    emerge --update --deep --newuse @world || true
    #echo '>> config.log <<'
    #cat /var/tmp/portage/dev-libs/libpcre2-10.42-r1/work/pcre2-10.42-abi_x86_64.amd64/config.log
    #echo '>> build.log <<'
    #cat /var/tmp/portage/dev-libs/libpcre2-10.42-r1/temp/build.log
    emerge --info
    echo "Finished: Updating @world set"

    echo "Setting timezone & locale info..."
    rm /etc/localtime || true
    echo "America/New_York" > /etc/timezone
    emerge --config sys-libs/timezone-data
    locale-gen
    env-update
    source /etc/profile
    echo "Finished: Setting timezone & locale info"

    echo "Building kernel..."
    eselect kernel set 1
    make
    echo "Finished: Building kernel"

    echo "Installing kernel..."
    make modules_install
    make install
    echo "Finished: Installing kernel"

    echo "Adding initramfs boot image..."
    dracut --kver=$(basename $(realpath /usr/src/linux) | sed 's/^linux-//')
    echo "Finished: Adding initramfs boot image"

    echo "Configuring network..."
    echo "$machine_name" > /etc/hostname
    rc-update add dhcpcd default
    echo "Finished: Configuring network"

    echo "Setting root password..."
    chpasswd <"$admin_credentials_file"
    echo "Finished: Setting root password"

    # configure rc.conf
    # configure keymaps
    # configure hwclock

    echo "Configuring syslog..."
    rc-update add syslog-ng default
    # need to configure syslog-ng
    #echo "Finished: Configuring syslog"

    echo "Configuring bootloader..."
    grub-install --target=arm64-efi --efi-directory=/boot
    grub-mkconfig -o /boot/grub/grub.cfg
    echo "Finished: Configuring bootloader"

    echo "Entering infinite loop..."
    while :; do sleep 10 ; echo "...infinite loop"; done

    echo "Finished: Installing base system"
fi
