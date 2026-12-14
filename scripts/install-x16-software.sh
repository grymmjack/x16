#!/usr/bin/env bash
# Download Commander X16 software to try in x16emu.
#
#   scripts/install-x16-software.sh [--force]
#
# 1. The community "launch SD card" collection (games, demos, apps, music, dev
#    tools; ~6,000 files, 390 MB unpacked) into $X16_SD (default ~/x16/sd), set
#    up so it boots into its LAUNCHER menu.
#    Source: https://github.com/voidstar78/X16_MANUALS/tree/main/LAUNCH_SD_CONTENT
#    Background: https://voidstar.blog/the-commander-x16-launch-sd-content-explained/
# 2. X16Community/x16-demo (official demos + BASIC sources) into ~/x16/x16-demo.
# 3. The x16browse (TUI browser) and x16-launch commands into ~/.local/bin,
#    and ~/x16/forum, a folder for files you download from cx16forum.com.
#
# Needs: curl, unzip, git, sha256sum, and x16emu (scripts/install-x16emu.sh).
# Override the SD build with X16_SD_ZIP / X16_SD_SHA256 when a newer one appears.
set -euo pipefail

FORCE=0; [ "${1:-}" = "--force" ] && FORCE=1
HERE="$(cd "$(dirname "$0")" && pwd)"
BASE="${X16_BASE:-$HOME/x16}"
SD="${X16_SD:-$BASE/sd}"
ZIPNAME="${X16_SD_ZIP:-X16_SD_2026_PR1248.ZIP}"
SHA="${X16_SD_SHA256:-d5bace4a744514a1c1c691a65c539866c71c1597c3c97ee89c8e9b6602e42d80}"
URL="https://media.githubusercontent.com/media/voidstar78/X16_MANUALS/main/LAUNCH_SD_CONTENT/$ZIPNAME"

mkdir -p "$BASE" "$HOME/.local/bin"

# --- 1. launch SD collection ------------------------------------------------
if [ -d "$SD" ] && [ $FORCE -eq 0 ]; then
  echo "SD collection already at $SD (use --force to replace)"
else
  TMP="$(mktemp -d)"; trap 'rm -rf "$TMP"' EXIT
  echo "Downloading $ZIPNAME (~160 MB)..."
  curl -fL --progress-bar -o "$TMP/sd.zip" "$URL"
  if [ -n "$SHA" ]; then
    echo "$SHA  $TMP/sd.zip" | sha256sum -c --quiet - || { echo "checksum mismatch" >&2; exit 1; }
  fi
  # refuse archives with absolute or parent-directory paths
  if unzip -Z1 "$TMP/sd.zip" | grep -qE '^/|(^|/)\.\.(/|$)'; then
    echo "unsafe paths in archive, not extracting" >&2; exit 1
  fi
  unzip -q "$TMP/sd.zip" -d "$TMP/x"
  top="$(find "$TMP/x" -mindepth 1 -maxdepth 1 -type d | head -1)"
  rm -rf "$SD"
  mv "$top" "$SD"
  echo "Unpacked to $SD"
fi

# Boot straight into the menu (what SYSTEM/SYSTEM-BOOT/BOOT-LAUNCHER.PRG does
# on a real card). Keep any AUTOBOOT.X16 that is already there.
if [ ! -e "$SD/AUTOBOOT.X16" ] && [ -f "$SD/APPS/LAUNCHER.PRG" ]; then
  cp "$SD/APPS/LAUNCHER.PRG" "$SD/AUTOBOOT.X16"
fi

# --- 2. official demos -------------------------------------------------------
DEMO="$BASE/x16-demo"
if [ -d "$DEMO/.git" ]; then
  git -C "$DEMO" pull --quiet --ff-only
else
  git clone --quiet https://github.com/X16Community/x16-demo.git "$DEMO"
fi

# --- 3. commands + forum drop folder ------------------------------------------
# symlinks, so a git pull of this repo updates them
for c in x16browse x16-launch; do
  chmod +x "$HERE/$c"
  ln -sf "$HERE/$c" "$HOME/.local/bin/$c"
done
mkdir -p "$BASE/forum"
[ -f "$BASE/forum/README.TXT" ] || cat > "$BASE/forum/README.TXT" <<'TXT'
Save files you download from https://cx16forum.com/forum/viewforum.php?f=29
(or itch.io) here: .ZIP, .PRG, .BAS. In x16browse, Enter on a .ZIP unpacks it
next to itself and runs its manifest.json start file or its one program.
Press o in x16browse to open the forum's Downloads board.
TXT

cat <<EOF

Done.
  x16browse                      browse everything and run it (? for keys)
  x16-launch                     LAUNCHER menu (arrows + Enter, F1 for help)
  x16-launch GAMES/PLANET-X16    boot one title
  x16-launch --list GAMES        see what's there
  x16emu -bas $DEMO/basic/raytracer.bas -run
EOF
