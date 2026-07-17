#!/usr/bin/env bash
set -euo pipefail

DOTFILES="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
XDG_CONFIG_HOME="${XDG_CONFIG_HOME:-$HOME/.config}"

backup_and_link() {
    local src="$1"
    local dst="$2"

    if [ -L "$dst" ]; then
        rm "$dst"
    elif [ -f "$dst" ]; then
        echo "Backing up existing $dst -> ${dst}.bak"
        mv "$dst" "${dst}.bak"
    fi

    mkdir -p "$(dirname "$dst")"
    ln -sf "$src" "$dst"
    echo "Linked $dst -> $src"
}

echo "Installing dotfiles from $DOTFILES"

# Shell configs
backup_and_link "$DOTFILES/.zshrc" "$HOME/.zshrc"
backup_and_link "$DOTFILES/.bashrc" "$HOME/.bashrc"

# XDG config files
backup_and_link "$DOTFILES/shell/config/aliases" "$XDG_CONFIG_HOME/shell/aliases"
backup_and_link "$DOTFILES/shell/config/functions" "$XDG_CONFIG_HOME/shell/functions"

echo ""
echo "Done! Restart your shell or run:"
echo "  source ~/.zshrc"
