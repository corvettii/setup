build:
	packer build .

format:
	packer fmt .
init:
	packer init .
	sudo cp /Library/Python/3.8/site-packages/prlsdkapi.pth /Library/Developer/CommandLineTools/Library/Frameworks/Python3.framework/Versions/3.9/lib/python3.9/site-packages/
# prlctl stop rhinoceros --kill ; prlctl unregister rhinoceros ; packer build -force -on-error=abort -timestamp-ui .
#curl -i https://bouncer.gentoo.org/fetch/root/all/releases/arm64/autobuilds/current-stage3-arm64-openrc/ | grep -i ^location:
#curl -i https://gentoo.osuosl.org/releases/arm64/autobuilds/current-install-arm64-minimal/ | grep -i href | sed 's/^.*Href="\([^"]\{1,\}\)".*$/\1/gi' | grep '\.iso' 
#curl https://qa-reports.gentoo.org/output/service-keys.gpg | gpg --import
#curl -i https://bouncer.gentoo.org/fetch/root/all/releases/arm64/autobuilds/current-stage3-arm64-openrc | grep -i ^location:
#curl -Li https://gentoo.osuosl.org//releases/arm64/autobuilds/current-stage3-arm64-openrc | grep -i href | sed 's/^.*Href="\([^"]\{1,\}\)".*$/\1/gi' | grep '\.tar\.xz'
prlctl stop rhinoceros --kill ; prlctl unregister rhinoceros ; packer build -force -on-error=abort -timestamp-ui .
