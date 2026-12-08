#!/bin/bash
# 說明：加入 Debian backports 套件來源，從 backports 安裝較新的 tmux 與 git

set -e

read -r ID CODENAME < <(. /etc/os-release && echo "$ID ${VERSION_CODENAME:-}")
if [ "$ID" != debian ] || [ -z "$CODENAME" ]; then
    echo "backports: only Debian with VERSION_CODENAME in /etc/os-release is supported." >&2
    exit 1
fi
BACKPORTS="$CODENAME-backports"

echo "deb http://deb.debian.org/debian/ $BACKPORTS main" |
    sudo tee /etc/apt/sources.list.d/backports.list > /dev/null

sudo apt update
sudo apt install -y -t "$BACKPORTS" tmux git
