#!/bin/sh
yay -Syyu --noconfirm
yay -Sy archlinux-keyring --noconfirm
yay -Syyu --noconfirm


cd ~/.dotfiles/install/terminal/
for installer in ./*.sh; do source $installer; done

cd ~/.dotfiles/install/development/
for installer in ./*.sh; do source $installer; done

cd ~/.dotfiles/install/apps/
for installer in ./*.sh; do source $installer; done

cd ~/.dotfiles/install/hyprland/
for installer in ./*.sh; do source $installer; done
