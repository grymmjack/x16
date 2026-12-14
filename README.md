# x16

Notes, tools and a cheatsheet for the [Commander X16](https://www.commanderx16.com/) and its
emulator, [x16emu](https://github.com/X16Community/x16-emulator).

## Cheatsheet

- [`cheatsheet/index.html`](cheatsheet/index.html): one-page reference (open it in a browser)
- [`cheatsheet/x16-cheatsheet.pdf`](cheatsheet/x16-cheatsheet.pdf): the same page as a printable PDF

It covers where to find software (and the launch SD collection), emulator hotkeys and command-line options, the debugger, emulator I/O registers, the
memory map, VERA registers and VRAM layout, BASIC V2 + X16 statements, the FMPLAY/PSGPLAY
music macros, the main KERNAL calls, CMDR-DOS commands and the machine-language monitor. Facts
are taken from the x16-emulator README (r49) and the
[X16 Programmer's Reference Guide](https://github.com/X16Community/x16-docs).

## Install the emulator (Linux)

```sh
sudo apt install build-essential libsdl2-dev zlib1g-dev curl unzip   # Debian/Ubuntu
scripts/install-x16emu.sh          # or: scripts/install-x16emu.sh r49
```

The script builds `x16emu` and `makecart` from source at the release tag, takes `rom.bin`, the
symbol files, the empty SD card image and the official PDFs (Programmer's Reference Guide,
emulator README) from the matching release zip, installs everything into
`~/.local/share/x16emu`, and links `~/.local/bin/x16emu`.

Override locations with `X16_SRC` (source checkout, default `~/git/x16-emulator`) and
`X16_HOME` (install dir, default `~/.local/share/x16emu`).

## Try it

```sh
x16emu -scale 2 -rtc                               # boot to BASIC
x16emu -bas examples/hello.bas -run                # colour bars + a jingle
x16emu -fsroot ~/x16 -startin ~/x16                # host folder as drive 8
```

## Software to try: the launch SD collection

```sh
scripts/install-x16-software.sh        # ~160 MB download, 390 MB unpacked
x16-launch                             # boots into the LAUNCHER menu
```

The installer fetches the community **launch SD card**, the collection that shipped with the
X16, from [voidstar78/X16_MANUALS](https://github.com/voidstar78/X16_MANUALS/tree/main/LAUNCH_SD_CONTENT).
It holds about 6,000 files: games (Planet X16, Chase Vault, Rally Speedway, PETSCII Robots, Portal16,
Infocom adventures and more), demos, music players and songs, paint and image tools, assemblers,
Forth and Tiny Pascal. It goes into `~/x16/sd`, set to boot straight into AndyMT's LAUNCHER menu,
with checksum and path checks before unpacking. See
[the write-up of what's on it](https://voidstar.blog/the-commander-x16-launch-sd-content-explained/).
The installer also clones [X16Community/x16-demo](https://github.com/X16Community/x16-demo) to
`~/x16/x16-demo` and installs [`x16-launch`](scripts/x16-launch) into `~/.local/bin`.

```sh
x16-launch                          # menu: arrows, Enter, F1 for help
x16-launch GAMES/PLANET-X16         # boot one title's folder (its AUTOBOOT.X16)
x16-launch GAMES-PET/PORTAL16.PRG   # load and run one program
x16-launch --list GAMES             # list a folder
x16-launch -- -warp -debug          # extra x16emu options go after --
x16emu -bas ~/x16/x16-demo/basic/raytracer.bas -run
```

The collection isn't copied into this repo: its titles belong to their authors (see
`SYSTEM/LICENSE.TXT` on the card), so the script downloads it from the source. Override the
location with `X16_SD`, or pick a newer build with `X16_SD_ZIP` and `X16_SD_SHA256`.

Other places to find software:
[cx16forum Downloads](https://cx16forum.com/forum/viewforum.php?f=29) (with "Try It Now" in the
web emulator; many older uploads need ROM R38),
[itch.io](https://itch.io/games/tag-commander-x16), and
[a 2022 game set on archive.org](https://archive.org/details/8-bit-productions-commander-x-16-games.-7z).

## Official docs

- Programmer's Reference Guide (r49 PDF, CC BY-SA):
  [`docs/Commander X16 Programmer's Reference Guide.pdf`](docs/) — source:
  <https://github.com/X16Community/x16-docs>
- Emulator README: <https://github.com/X16Community/x16-emulator#readme>
