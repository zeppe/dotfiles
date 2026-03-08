#!/usr/bin/env bash
set -euo pipefail

DOTFILES_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
BACKUP_DIR="$HOME/.dotfiles_backup/$(date +%Y%m%d_%H%M%S)"

# Map: source (relative to repo) -> target (in $HOME)
declare -A LINKS=(
    ["nvim"]="$HOME/.config/nvim"
)

backup_and_link() {
    local src="$1"
    local target="$2"

    # Already correct symlink
    if [ -L "$target" ] && [ "$(readlink "$target")" = "$src" ]; then
        echo "  [ok]     $target"
        return
    fi

    # Back up existing file/dir
    if [ -e "$target" ] || [ -L "$target" ]; then
        mkdir -p "$BACKUP_DIR"
        mv "$target" "$BACKUP_DIR/"
        echo "  [backup] $target -> $BACKUP_DIR/$(basename "$target")"
    fi

    mkdir -p "$(dirname "$target")"
    ln -s "$src" "$target"
    echo "  [linked] $src -> $target"
}

echo "Installing dotfiles from $DOTFILES_DIR"
echo ""

for rel_src in "${!LINKS[@]}"; do
    target="${LINKS[$rel_src]}"
    backup_and_link "$DOTFILES_DIR/$rel_src" "$target"
done

echo ""
echo "Done."
