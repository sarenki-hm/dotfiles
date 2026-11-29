git clone https://github.com/jandamm/zgenom.git "${HOME}/.config/zgenom"
stow -d ./stow -t ~ navi
stow -d ./stow -t ~ config
stow -d ./stow -t ~ bin

mkdir -p ~/.bin

wget "https://github.com/denisidoro/navi/releases/download/v2.24.0/navi-v2.24.0-x86_64-unknown-linux-musl.tar.gz"
atool --extract-to /tmp navi-*
mv navi ~/.bin/
chmod +x ~/.bin/navi

FONTS="./fonts"
FONT_DIR="$HOME/.local/share/fonts/"
cd "$FONT_ARCH"
mkdir -p "$FONT_DIR"
7z e $FONTS/nerd-fonts.7z -o"$FONT_DIR"
7z e $FONTS/MS.7z -o"$FONT_DIR"
7z x $FONTS/monaspace.7z -o"$FONT_DIR"

echo "✅ Extract fonts completed"
