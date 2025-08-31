# corvetti/setup

Personal computing environment setup automation for Ryan Corvetti

## Usage

### Requirements

-   Homebrew v4 - https://brew.sh/
-   Python3 (`brew install python`)
-   Parallels Desktop Professional v18 (`brew install parallels`)
-   Parallels Virtualization SDK - (`brew install parallels-virtualization-sdk`)
-   Packer v1 (`brew install packer`)
-   GnuPG v2 (`brew install gpg`)

### Setup

You must initialize the project via `packer` to ensure any missing plugins are installed.

```
packer init .
```

When running the build later on, you may encounter an error citing the `prlctl` tool is missing.

_After installing the required `parallels-virtualization-sdk` package, you may need to copy the path file over to the latest version of python:_

```
sudo cp /Library/Python/3.8/site-packages/prlsdkapi.pth /Library/Developer/CommandLineTools/Library/Frameworks/Python3.framework/Versions/3.9/lib/python3.9/site-packages/
``

## Todo

-   optionally copy cacert
-   select profile via config
-   select alternate/additional profile(s)
-   harden build options
-   build emacs with custom flags
-   refactor emacs org mode config
