# TODO device specific
# paths
export TOR_WATCH="$HOME/Downloads/.torrenty"

## changing default config folder
export XDG_DATA_HOME="$HOME/.local/share"
export XDG_STATE_HOME="$HOME/.local/state"
export XDG_CACHE_HOME="$HOME/.cache"
export XDG_CONFIG_HOME="$HOME/.config"
export XDG_CONFIG_DIRS=/usr/etc/xdg:/etc/xdg
export XDG_DOWNLOAD_DIR="$HOME/Downloads"
export XDG_SCREENSHOTS_DIR="$HOME/Documents/share/Screens/"
export XDG_PICTURES_DIR="$HOME/Pictures/"
export XDG_DESKTOP_DIR="$HOME/"
export XDG_DOCUMENTS_DIR="$HOME/Documents/"
export XDG_MUSIC_DIR="$HOME/Musics/"
export XDG_PICTURES_DIR="$HOME/Pictures/"
export XDG_VIDEOS_DIR="$HOME/Videos/"
export GTK2_RC_FILES="$HOME/.config/gtkrc-2.0"
export GNUPGHOME="$XDG_DATA_HOME"/gnupg
export LESSHISTFILE="$XDG_CACHE_HOME"/less/history
export HISTFILE="${XDG_STATE_HOME}"/bash/history
export ROFI="$HOME/.config/rofi/scripts"

# PATHS
# export LUA_INIT="@$HOME/.bin/lua/init.lua"
# export BABASHKA_PRELOADS='(load-file (str (System/getenv "HOME") "/.bin/clj/init.clj"))'
# PATH="/usr/local/sbin:/usr/local/bin:/usr/bin/core_perl:/usr/bin:$HOME/.config/bspwm/panel:$HOME/.bin:$HOME/.local/share/gem/ruby/2.7.0/bin:$SELENIUM"
export GRAALVM_HOME="$HOME/.local/share/sdkman/candidates/java/25.4.4+1-graal"
export GOPATH="$XDG_DATA_HOME"/go
export CARGO_HOME="$XDG_DATA_HOME"/cargo
export SCRIPTS="$HOME/.bin"
PATH="/usr/local/sbin:/usr/local/bin:/usr/bin/core_perl:/usr/bin:$HOME/.local/share/gem/ruby/2.7.0/bin:$GRAALVM_HOME/bin:$SELENIUM:$(go env GOPATH)/bin:$CARGO_HOME/bin:$HOME/.local/bin:$SCRIPTS"
export PATH="$HOME/.local/share/gem/ruby/4.0.0/bin:$PATH"

export PATH

export TOR_DIR="/media/multi/Downloads"

# Default Apps
export OPENER="xdg-open"
export PAGER="less"
export DISPLAY=:0
# TERM is not available 
export TERMINAL="wezterm"
export TERM_FONT=" --config font_size=%d "
export TERM_RUN=' start --class "%s" -- %s '
export TERM_LT="foot"
export TERM_LT_FONT=" -f 'UbuntuMono Nerd Font:size=%d' "
export TERM_LT_RUN=' --app-id "%s" -e %s'

# APP specific
# export BROWSER="org.qutebrowser.qutebrowser.desktop"
# export READER="zathura"
export UNCRUSTIFY_CONFIG="$XDG_CONFIG_HOME"/uncrustify/uncrustify.cfg
export SCREENRC="$XDG_CONFIG_HOME"/screen/screenrc
export HYPRSHOT_DIR="$HOME"/Documents/share/Screens


# configs
export QT_QPA_PLATFORMTHEME="qt5ct"
export MPD_PORT=6666

# distrobox
command_not_found_handle() {
# don't run if not in a container
  if [ ! -e /run/.containerenv ] && [ ! -e /.dockerenv ]; then
    exit 127
  fi
  distrobox-host-exec "${@}"
}
if [ -n "${ZSH_VERSION-}" ]; then
  command_not_found_handler() {
    command_not_found_handle "$@"
 }
fi

# vi: ft=zsh
