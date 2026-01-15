#!/bin/bash

# Terminal Settings Installation Script
# This script symlinks or copies configuration files to their proper locations

set -e

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
echo "Installing terminal settings from: $SCRIPT_DIR"

# Function to backup and link
backup_and_link() {
    local source_file="$1"
    local target_file="$2"
    local dir=$(dirname "$target_file")

    if [ ! -d "$dir" ]; then
        echo "Creating directory: $dir"
        mkdir -p "$dir"
    fi

    if [ -e "$target_file" ] || [ -L "$target_file" ]; then
        local backup="${target_file}.backup.$(date +%Y%m%d%H%M%S)"
        echo "Backing up existing: $target_file -> $backup"
        mv "$target_file" "$backup"
    fi

    echo "Linking: $source_file -> $target_file"
    ln -s "$source_file" "$target_file"
}

# Zsh
echo "Setting up Zsh..."
backup_and_link "$SCRIPT_DIR/zsh/.zshrc" "$HOME/.zshrc"
backup_and_link "$SCRIPT_DIR/zsh/.zshenv" "$HOME/.zshenv"
backup_and_link "$SCRIPT_DIR/zsh/starship.toml" "$HOME/.config/starship.toml"

# Neovim
echo "Setting up Neovim..."
backup_and_link "$SCRIPT_DIR/nvim/init.lua" "$HOME/.config/nvim/init.lua"
if [ -d "$SCRIPT_DIR/nvim/lua" ]; then
    backup_and_link "$SCRIPT_DIR/nvim/lua" "$HOME/.config/nvim/lua"
fi

# Vim
echo "Setting up Vim..."
backup_and_link "$SCRIPT_DIR/vim/.vimrc" "$HOME/.vimrc"
if [ -d "$SCRIPT_DIR/vim/dracula" ]; then
    mkdir -p "$HOME/.vim/pack/themes/start"
    rm -rf "$HOME/.vim/pack/themes/start/dracula" 2>/dev/null || true
    cp -r "$SCRIPT_DIR/vim/dracula" "$HOME/.vim/pack/themes/start/"
    echo "Installed Dracula theme for Vim"
fi

# Git
echo "Setting up Git..."
backup_and_link "$SCRIPT_DIR/git/.gitconfig" "$HOME/.gitconfig"

# Fish (optional)
if [ -f "$SCRIPT_DIR/fish/config.fish" ]; then
    echo "Setting up Fish..."
    backup_and_link "$SCRIPT_DIR/fish/config.fish" "$HOME/.config/fish/config.fish"
fi

echo ""
echo "Installation complete!"
echo "Please restart your terminal or run: exec zsh"
echo ""
echo "Recommended additional installations:"
echo "  brew install starship fzf neovim"
echo "  brew install --cask font-hack-nerd-font"
