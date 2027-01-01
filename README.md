# dotfiles

Most desktop rices hide behind a heavyweight dotfile manager, a framework, or an entire
declarative OS. This repository is a plain collection of configuration files for a
Fedora desktop built around the Niri Wayland compositor, DankMaterialShell (DMS), Fish,
Kitty, Fastfetch, and a personal wallpaper set. It is versioned with Git and deployed by
copying files into `~/.config`.

## Key Features

- **Niri compositor config** with multi-layout keyboard switching (`us`, `ru`, `ua`) and DMS includes.
- **DankMaterialShell setup** with themes, dock settings, plugins, and a calculator plugin lockfile.
- **Fish shell environment** with aliases, Starship prompt, FZF, and Fastfetch on startup.
- **Kitty and Fastfetch configs** for a transparent terminal and a compact Fedora-branded fetch.
- **Wallpaper collection** wired to the DMS wallpaper carousel.

## Quick Start

```sh
git clone https://github.com/Traliran/dotfiles.git ~/dotfiles
cd ~/dotfiles
mkdir -p ~/.config
cp -r dms fish kitty fastfetch niri ~/.config/
cp -r wallpapers ~/
```

Then log into a Niri session with DMS and Fish as your shell. Review
[Requirements](#requirements) and [Configuration](#configuration) before copying over
an existing setup.

## Requirements

Base tools:

- Niri Wayland compositor
- DankMaterialShell (DMS)
- Fish, Kitty, Fastfetch
- `jq` for `niri/scripts/keyboard-layout.sh`
- Starship and FZF for the Fish startup configuration

Install the common packages with your distribution's package manager.

| Distro | Command |
| --- | --- |
| Fedora | `sudo dnf install fish kitty fastfetch jq fzf starship` |
| Debian / Ubuntu | `sudo apt install fish kitty jq fzf` (install `fastfetch` and `starship` from upstream if unavailable) |
| Arch Linux | `sudo pacman -S fish kitty fastfetch jq fzf starship` |

Niri and DankMaterialShell are not available in every default repository; install them
using your distribution's packages or their upstream installation instructions.

## Deployment

The repository has no build step and no install script. Deploy files manually:

```sh
cp -r dms fish kitty fastfetch niri ~/.config/
cp -r wallpapers ~/
```

Niri automatically loads the shared modules referenced from `~/.config/niri/config.kdl`:

```kdl
include "dms/windowrules.kdl"
include "dms/input.kdl"
include "dms/binds.kdl"
include "dms/layout.kdl"
include "dms/outputs.kdl"
include "dms/cursor.kdl"
include "dms/animations.kdl"
```

## Configuration

All directories except `wallpapers/` are intended for `~/.config/<name>`. Wallpapers
are expected in `~/wallpapers`, matching the DMS wallpaper carousel setting.

Two files contain hardcoded user paths from the original setup:

- `dms/plugin_settings.json` stores an absolute home path for `wallpaperDirectory`.
- `niri/config.kdl` invokes `keyboard-layout.sh` through an absolute home path for the layout keybindings.

Update those paths to match your username and directory layout.

Keyboard layout switching: `Mod+Space` toggles US English and Russian, while
`Mod+Shift+Space` cycles US English, Russian, and Ukrainian. The script can also be
called directly:

```sh
~/.config/niri/scripts/keyboard-layout.sh toggle
~/.config/niri/scripts/keyboard-layout.sh cycle
~/.config/niri/scripts/keyboard-layout.sh 0
```

## Project layout

```text
dms/          DankMaterialShell settings, monitors, profiles, and plugins
fastfetch/    Fastfetch config, ASCII art, and schema setup
fish/         Fish config, variables, completions, conf.d, and functions
kitty/        Kitty terminal configuration
niri/         Niri config, shared DMS modules, backups, and layout script
wallpapers/   Wallpaper collection for the DMS carousel
LICENSE       Apache License 2.0
```

## License

Apache License 2.0. See [LICENSE](LICENSE) for the full text.
