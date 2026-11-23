#!/bin/bash

sudo zypper install -y zsh
chsh -s $(which zsh)

# sudo zypper install -y go rust luajit lua54-devel lua-fennel podman
sudo zypper install -y wget rofi wezterm curl gawk wget mpv mpv-mpris 7zip chromium fzf fd ripgrep tealdeer bat eza stow
sudo zypper install -y meld qalculate-gtk fx  zathura-plugin-pdf-mupdf zathura-plugin-cb
sudo zypper install -y --no-recommends git clojure keepassxc atool
#packman
sudo zypper install -y yad opi
# OPI
sudo opi -n codecs

# flatpak installed with distrobox
flatpak remote-add --if-not-exists flathub https://dl.flathub.org/repo/flathub.flatpakrepo

mkdir -p ~/.bin

wget "https://github.com/denisidoro/navi/releases/download/v2.24.0/navi-v2.24.0-x86_64-unknown-linux-musl.tar.gz"
atool --extract navi-*
mv navi ~/.bin

stow -d ./stow -t ~ navi
