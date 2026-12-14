# x16

Notes, tools and a cheatsheet for the [Commander X16](https://www.commanderx16.com/) and its
emulator, [x16emu](https://github.com/X16Community/x16-emulator).

## Cheatsheet

- [`cheatsheet/index.html`](cheatsheet/index.html): one-page reference (open it in a browser)
- [`cheatsheet/x16-cheatsheet.pdf`](cheatsheet/x16-cheatsheet.pdf): the same page as a printable PDF

It covers emulator hotkeys and command-line options, the debugger, emulator I/O registers, the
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

## Official docs

- Programmer's Reference Guide: <https://github.com/X16Community/x16-docs>
  (the PDF ships in each emulator release zip; the install script puts it in
  `~/.local/share/x16emu/docs`)
- Emulator README: <https://github.com/X16Community/x16-emulator#readme>
