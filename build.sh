#!/bin/bash
set -ex
export DEBIAN_FRONTEND=noninteractive TZ=UTC
apt-get update
# Same package list as before; on Ubuntu 20.04 python2 and openjdk-8 exist
apt-get install -y git gnupg flex bison build-essential zip curl zlib1g-dev gcc-multilib \
  g++-multilib libc6-dev-i386 lib32ncurses5-dev x11proto-core-dev libx11-dev lib32z1-dev \
  libgl1-mesa-dev libxml2-utils xsltproc unzip fontconfig python2 python3 openjdk-8-jdk \
  bc ccache rsync libssl-dev libncurses5 lzop tzdata ca-certificates
ln -sf /usr/bin/python2 /usr/bin/python      # Android 9 scripts call "python"
git config --global user.name ci; git config --global user.email ci@example.com
curl -s https://storage.googleapis.com/git-repo-downloads/repo > /usr/local/bin/repo
chmod +x /usr/local/bin/repo
mkdir -p /work/twrp && cd /work/twrp
repo init --depth=1 --no-clone-bundle -u https://github.com/minimal-manifest-twrp/platform_manifest_twrp_omni.git -b twrp-9.0
repo sync -c --no-clone-bundle --no-tags -j8
mkdir -p device/infinix && cp -r /work/Infinix-X653C device/infinix/
export ALLOW_MISSING_DEPENDENCIES=true LC_ALL=C
source build/envsetup.sh
lunch omni_Infinix-X653C-eng
mka recoveryimage -j$(nproc)
mkdir -p /work/out && cp out/target/product/Infinix-X653C/recovery.img /work/out/
ls -l /work/out/recovery.img
