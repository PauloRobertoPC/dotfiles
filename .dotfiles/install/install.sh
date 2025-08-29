#!/bin/bash
sudo dnf update
sudo dnf install -y curl wget git

cd ~/.dotfiles/install/terminal/
for installer in ./*.sh; do source $installer; done

cd ~/.dotfiles/install/development/
for installer in ./*.sh; do source $installer; done

cd ~/.dotfiles/install/apps/
for installer in ./*.sh; do source $installer; done

#cd ~/.dotfiles/install/hyprland/
#for installer in ./*.sh; do source $installer; done
