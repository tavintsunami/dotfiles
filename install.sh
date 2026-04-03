#!/usr/bin/env bash

set -e

DOTFILES_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

echo "==> Installing dotfiles from $DOTFILES_DIR"

# Detect OS
OS="$(uname -s)"
case "$OS" in
  Darwin) echo "==> macOS detected" ;;
  Linux)  echo "==> Linux detected" ;;
  *)      echo "Unsupported OS: $OS" && exit 1 ;;
esac

# Create config dirs if needed
mkdir -p ~/.config/nvim
mkdir -p ~/.config/kitty

# Helper to create symlink
link() {
  local src="$1"
  local dest="$2"

  if [ -e "$dest" ] && [ ! -L "$dest" ]; then
    echo "  Backing up existing $dest -> ${dest}.bak"
    mv "$dest" "${dest}.bak"
  fi

  ln -sfn "$src" "$dest"
  echo "  Linked $dest -> $src"
}

echo ""
echo "==> Linking Neovim..."
link "$DOTFILES_DIR/nvim" ~/.config/nvim

echo ""
echo "==> Linking Kitty..."
link "$DOTFILES_DIR/kitty" ~/.config/kitty

echo ""
echo "==> Linking TMUX..."
link "$DOTFILES_DIR/tmux.conf" ~/.tmux.conf

echo ""
echo "==> Done! Restart your terminal."
