#!/usr/bin/env bash
set -euo pipefail

DOTFILES="$HOME/dotfiles"

ln -sf "$DOTFILES/zshrc"         "$HOME/.zshrc"
ln -sf "$DOTFILES/zshenv"        "$HOME/.zshenv"
ln -sf "$DOTFILES/gitconfig"     "$HOME/.gitconfig"
ln -sf "$DOTFILES/hushlogin"     "$HOME/.hushlogin"
ln -sf "$DOTFILES/ripgreprc"     "$HOME/.ripgreprc"
ln -sf "$DOTFILES/ignore"        "$HOME/.ignore"

mkdir -p "$HOME/.config/ghostty"
mkdir -p "$HOME/.config/tmux"
mkdir -p "$HOME/.config/gh"

ln -sf "$DOTFILES/config/ghostty/config" "$HOME/.config/ghostty/config"
ln -sf "$DOTFILES/config/tmux/tmux.conf" "$HOME/.config/tmux/tmux.conf"
ln -sf "$DOTFILES/config/gh/config.yml"  "$HOME/.config/gh/config.yml"
ln -sf "$DOTFILES/config/nvim"           "$HOME/.config/nvim"

echo "Dotfiles linked. Run 'brew bundle --global' to install packages."
