#!/bin/bash

sudo zypper install -y zsh
chsh -s $(which zsh)

# sudo zypper install -y go rust luajit lua54-devel lua-fennel podman
sudo zypper install -y wget rofi wezterm curl gawk wget mpv mpv-mpris 7zip chromium fzf fd ripgrep bat eza stow
sudo zypper install -y tealdeer 
sudo zypper install -y bat eza 
sudo zypper install -y meld qalculate-gtk fx
sudo zypper install -y zathura-plugin-pdf-mupdf zathura-plugin-cb
sudo zypper install -y --no-recommends git clojure keepassxc 
sudo zypper install -y --no-recommends atool
#packman
sudo zypper install -y yad opi
# OPI
sudo opi -n codecs

# flatpak installed with distrobox
flatpak remote-add --if-not-exists flathub https://dl.flathub.org/repo/flathub.flatpakrepo
