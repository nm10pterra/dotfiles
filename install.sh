#!/usr/bin/env bash

set -euo pipefail

DOTFILES_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

if ! command -v brew >/dev/null 2>&1; then
    if [[ -x /opt/homebrew/bin/brew ]]; then
        eval "$(/opt/homebrew/bin/brew shellenv)"
    elif [[ -x /usr/local/bin/brew ]]; then
        eval "$(/usr/local/bin/brew shellenv)"
    else
        echo "Error: Homebrew is not installed."
        exit 1
    fi
fi

echo "===> Installing Homebrew dependencies..."

brew bundle \
    --file="$DOTFILES_DIR/Brewfile" \
    --no-upgrade

PACKAGES=(
    ghostty
    zsh
    starship
    superfile
    grok-build
)

echo "===> Checking for dotfile conflicts..."

stow \
    --dir="$DOTFILES_DIR" \
    --target="$HOME" \
    --no-folding \
    --simulate \
    --verbose \
    "${PACKAGES[@]}"

echo "===> Linking dotfiles..."

stow \
    --dir="$DOTFILES_DIR" \
    --target="$HOME" \
    --no-folding \
    --verbose \
    "${PACKAGES[@]}"

echo ""
echo "Dotfiles installed successfully."
