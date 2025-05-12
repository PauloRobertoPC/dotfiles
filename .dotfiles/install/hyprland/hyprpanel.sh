#!/bin/sh
yay -S pipewire libgtop bluez bluez-utils btop networkmanager dart-sass wl-clipboard brightnessctl swww python gnome-bluetooth-3.0 pacman-contrib power-profiles-daemon gvfs --noconfirm
yay -S grimblast-git gpu-screen-recorder hyprpicker matugen-bin python-gpustat hyprsunset --noconfirm

# Installs HyprPanel to ~/.config/ags
git clone https://github.com/Jas-SinghFSU/HyprPanel.git && \
    ln -s $(pwd)/HyprPanel $HOME/.config/ags

# Do this while HyprPanel is not compatible with ags v2
./~/.config/ags/make_agsv1.sh
