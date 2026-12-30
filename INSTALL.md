# Installing and building Pokémon Magenta Version

These instructions explain how to set up the tools required to build **Pokémon Magenta Version**, including [**rgbds**](https://github.com/gbdev/rgbds) (version **1.0.4**, matching [`.rgbds-version`](.rgbds-version)), which assembles the source files into a ROM.

No official Pokémon ROM is required: the project builds from the assembly source in this repository. If you run into trouble, open an issue in this repository.

## Quick start (Linux / macOS / WSL)

```bash
# install make, gcc, git, and rgbds 1.0.4 (see platform sections below)
git clone https://github.com/reodling/PokeMagenta.git
cd PokeMagenta
make
```

This produces `pokemagenta.gbc` and `pokemagenta_debug.gbc` (2 MiB each). See [Build PokeMagenta](#build-pokemagenta) for details.

## Windows 10, 11, or newer

Download and install [**Windows Subsystem for Linux**](https://docs.microsoft.com/en-us/windows/wsl/install-win10). Then open the **WSL terminal**.

Update WSL's software before continuing. If you chose Debian, Ubuntu, or another distribution that uses `apt-get`, then enter this command:

```bash
apt-get update && apt-get upgrade
```

WSL has its own file system that's not accessible from Windows, but Windows files *are* accessible from WSL. You'll probably want to store PokeMagenta within Windows, so change the **current working directory** every time you open WSL.

For example, if you want to store PokeMagenta in **C:\Users\\*\<user>*\Desktop**, enter this command:

```bash
cd /mnt/c/Users/<user>/Desktop
```

(The Windows `C:\` drive is called `/mnt/c/` in WSL. Replace *\<user>* in the example path with your username.)

If this works, then follow [the instructions for **Linux**](#linux) below for whatever distribution you installed for WSL.

Otherwise, continue reading below for [the older Windows instructions](#windows-8-or-older).

## Windows 8 or older

Download [**Cygwin**](http://cygwin.com/install.html): **setup-x86_64.exe** for 64-bit Windows, **setup-x86.exe** for 32-bit.

Run setup and leave the default settings. At the "**Select Packages**" step, choose to install the following, all of which are in the "**Devel**" category:

- `make`
- `git`
- `gcc-core`

Double click on the text that says "**Skip**" next to each package to select the most recent version to install.

Then follow the [**rgbds** install instructions](https://rgbds.gbdev.io/install#pre-built) for Windows with Cygwin to install **rgbds 1.0.4**.

**Note:** If you already have an installed rgbds older than 1.0.0, you will need to update to 1.0.4. Ignore this if you have never installed rgbds before. If a version newer than 1.0.4 does not work, try downloading 1.0.4.

Now open the **Cygwin terminal** and enter the following commands.

Cygwin has its own file system that's within Windows, at **C:\cygwin64\home\\*\<user>***. If you don't want to store PokeMagenta there, you'll have to change the **current working directory** every time you open Cygwin.

For example, if you want to store PokeMagenta in **C:\Users\\*\<user>*\Desktop**:

```bash
cd /cygdrive/c/Users/<user>/Desktop
```

(The Windows `C:\` drive is called `/cygdrive/c/` in Cygwin. Replace *\<user>* in the example path with your username.)

Now you're ready to [build **PokeMagenta**](#build-pokemagenta).

## macOS

Install [**Homebrew**](https://brew.sh/). Follow the official instructions.

Open **Terminal** and prepare to enter commands.

Then follow the [**rgbds** instructions](https://rgbds.gbdev.io/install#pre-built) for macOS to install **rgbds 1.0.4**.

Now you're ready to [build **PokeMagenta**](#build-pokemagenta).

## Linux

Open **Terminal** and enter the following commands, depending on which distro you're using.

### Debian or Ubuntu

To install the software required for **PokeMagenta**:

```bash
sudo apt-get install make gcc git
```

Then follow the [**rgbds** instructions](https://rgbds.gbdev.io/install#building-from-source) to build **rgbds 1.0.4** from source.

### OpenSUSE

To install the software required for **PokeMagenta**:

```bash
sudo zypper install make gcc git
```

Then follow the [**rgbds** instructions](https://rgbds.gbdev.io/install#building-from-source) to build **rgbds 1.0.4** from source.

### Arch Linux

To install the software required for **PokeMagenta**:

```bash
sudo pacman -S make gcc git rgbds
```

If you want to compile and install **rgbds** yourself instead, then follow the [**rgbds** instructions](https://rgbds.gbdev.io/install#building-from-source) to build **rgbds 1.0.4** from source.

### Termux

To install the software required for **PokeMagenta**:

```bash
pkg install make clang git sed
```

To install **rgbds**:

```bash
pkg install rgbds
```

If you want to compile and install **rgbds** yourself instead, then follow the [**rgbds** instructions](https://rgbds.gbdev.io/install#building-from-source) to build **rgbds 1.0.4** from source.

### Other distros

If your distro is not listed here, try to find the required software in its repositories:

- `make`
- `gcc` (or `clang`)
- `git`
- `rgbds`

If `rgbds` is not available, you'll need to follow the [**rgbds** instructions](https://rgbds.gbdev.io/install#building-from-source) to build **rgbds 1.0.4** from source.

Now you're ready to [build **PokeMagenta**](#build-pokemagenta).

## Build PokeMagenta

To download the **PokeMagenta** source files:

```bash
git clone https://github.com/reodling/PokeMagenta.git
cd PokeMagenta
```

To build **pokemagenta.gbc** and **pokemagenta_debug.gbc**:

```bash
make
```

You can speed this up with `make -j$(nproc)`.

### Build with a local rgbds version

If you have different projects that require different versions of `rgbds`, it might not be convenient to install rgbds 1.0.4 globally. Instead, you can put its files in a directory within PokeMagenta, such as `PokeMagenta/rgbds-1.0.4/`. Then specify it when you run `make`:

```bash
make RGBDS=rgbds-1.0.4/
```

### Other Makefile targets and helpers

- `make DEBUG=1` — include assembler debug information alongside the normal build.
- `make clean` — delete generated `.o`, `.2bpp`, `.pic`, and `.pcm` intermediates plus the built ROMs, symbols, and maps.
- `make tools` — compile the helper utilities in `tools/` (also run automatically by `make`).
- `run_bgb.sh` — WSL helper that runs `make`, locates `bgb.exe` under `/mnt/c`, and opens `pokemagenta.gbc` in it.
- `.github/workflows/build.yml` — GitHub Actions installs RGBDS, runs `make`, and uploads the `pokemagenta-rom` artifact on pushes and pull requests to `main`.

See [**README.md**](README.md) for ROM header details, current build checksums, and project status.
