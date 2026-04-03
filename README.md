# dotfiles

Personal configuration files for Neovim + LazyVim, TMUX, and Kitty terminal.

## Tested on

- macOS (Apple Silicon)
- Arch Linux

## Contents

| Path | Target |
|------|--------|
| `nvim/` | `~/.config/nvim/` |
| `kitty/` | `~/.config/kitty/` |
| `tmux.conf` | `~/.tmux.conf` |

## Requirements

- [Neovim](https://neovim.io/) >= 0.9
- [tmux](https://github.com/tmux/tmux) >= 3.x
- [Kitty](https://sw.kovidgoyal.net/kitty/) >= 0.30
- [Git](https://git-scm.com/)
- A [Nerd Font](https://www.nerdfonts.com/) installed and set in your terminal

## Install

```bash
git clone git@github.com:tavintsunami/dotfiles.git ~/dotfiles
cd ~/dotfiles
chmod +x install.sh
./install.sh
```

The script creates symlinks from the repo to the expected config locations.
Existing configs are backed up with a `.bak` extension before being replaced.

## Neovim plugins

Plugins are managed by [LazyVim](https://www.lazyvim.org/).
On first launch, Neovim will automatically install all plugins.
The `lazy-lock.json` file pins plugin versions for reproducibility.
