#!/bin/sh
git clone https://github.com/neovim/neovim
cd neovim
make CMAKE_BUILD_TYPE=RelWithDebInfo
sudo make install


sudo apt-get install -y tree-sitte-cli
