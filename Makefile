build:
	packer build .

format:
	packer fmt .
init:
	packer init .
	sudo cp /Library/Python/3.8/site-packages/prlsdkapi.pth /Library/Developer/CommandLineTools/Library/Frameworks/Python3.framework/Versions/3.9/lib/python3.9/site-packages/
