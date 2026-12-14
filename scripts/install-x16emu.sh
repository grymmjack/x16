#!/usr/bin/env bash
# Build and install the Commander X16 emulator (x16emu) for the current user.
#
#   scripts/install-x16emu.sh [release-tag]     # default: r49
#
# - builds x16emu + makecart from X16Community/x16-emulator at the given tag
# - takes rom.bin, *.sym, the SD card image and the official PDFs from the
#   matching release zip (the ROM is built from a different repo, x16-rom)
# - installs into ~/.local/share/x16emu and symlinks ~/.local/bin/x16emu
#
# Needs: git, make, a C/C++ compiler, SDL2 + zlib dev headers, curl, unzip.
#   Debian/Ubuntu: sudo apt install build-essential libsdl2-dev zlib1g-dev curl unzip
set -euo pipefail

TAG="${1:-r49}"
SRC="${X16_SRC:-$HOME/git/x16-emulator}"
DEST="${X16_HOME:-$HOME/.local/share/x16emu}"
BIN="$HOME/.local/bin"
ZIP="x16emu_linux-x86_64-${TAG}.zip"
URL="https://github.com/X16Community/x16-emulator/releases/download/${TAG}/${ZIP}"

if [ -d "$SRC/.git" ]; then
  git -C "$SRC" fetch --tags --quiet
else
  git clone --quiet https://github.com/X16Community/x16-emulator.git "$SRC"
fi
git -C "$SRC" checkout --quiet "$TAG"
make -C "$SRC" -j"$(nproc)"

TMP="$(mktemp -d)"; trap 'rm -rf "$TMP"' EXIT
curl -fsSL -o "$TMP/$ZIP" "$URL"
unzip -q "$TMP/$ZIP" -d "$TMP/rel"

mkdir -p "$DEST/docs" "$BIN"
install -m 755 "$SRC/x16emu" "$SRC/makecart" "$DEST/"
install -m 644 "$TMP/rel/rom.bin" "$TMP/rel/"*.sym "$DEST/"
install -m 644 "$TMP/rel/"*.pdf "$DEST/docs/"
[ -f "$DEST/sdcard.img" ] || unzip -q "$TMP/rel/sdcard.img.zip" -d "$DEST/"
ln -sf "$DEST/x16emu" "$BIN/x16emu"
ln -sf "$DEST/makecart" "$BIN/x16-makecart"

echo "Installed: $("$BIN/x16emu" -version 2>/dev/null | head -1)"
echo "Docs:      $DEST/docs"
