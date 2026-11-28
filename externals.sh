git clone https://github.com/jandamm/zgenom.git "${HOME}/.zgenom"

mkdir -p ~/.bin

wget "https://github.com/denisidoro/navi/releases/download/v2.24.0/navi-v2.24.0-x86_64-unknown-linux-musl.tar.gz"
atool --extract navi-*
mv navi ~/.bin
rm navi-*

stow -d ./stow -t ~ navi
