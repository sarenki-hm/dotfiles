#!/bin/bash

sudo zypper install -y zsh
chsh -s $(which zsh)

# sudo zypper install -y go rust luajit lua54-devel lua-fennel podman
sudo zypper addrepo -f https://download.opensuse.org/repositories/Archiving/16.1/Archiving.repo
sudo zypper ar -f https://download.opensuse.org/repositories/utilities/16.1/utilities.repo
sudo zypper refresh

for pkg in wget rofi wezterm curl gawk wget mpv mpv-mpris 7zip chromium fzf fd ripgrep stow bat eza yad meld qalculate-gtk fx tealdeer zathura-plugin-pdf-mupdf zathura-plugin-cb; do
  sudo zypper install -y "$pkg" || printf '\033[31mSkipping %s\033[0m\n' "$pkg"
done


# verify alternatives
# tealdeer  tlrc zathura-plugin-pdf-mupdf zathura-plugin-cb
for pkg in git clojure keepassxc atool; do
	sudo zypper install -y --no-recommends "$pkg" || printf '\033[31mSkipping %s\033[0m\n' "$pkg"
done
#packman
sudo zypper install -y opi
# OPI
sudo opi -n codecs

# flatpak installed with distrobox
flatpak remote-add --if-not-exists flathub https://dl.flathub.org/repo/flathub.flatpakrepo
