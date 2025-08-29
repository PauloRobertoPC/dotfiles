#!/bin/sh
sudo dnf install -y python3 python3-pip pipx python3-devel
wget -qO- https://astral.sh/uv/install.sh | sh
pip3 install pynvim
