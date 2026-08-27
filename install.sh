#!/usr/bin/env bash
# Bootstrap script for this dotfiles repo.
# Safe by default: does a dry-run with GNU Stow first so you can review
# what would be symlinked before anything touches $HOME.
#
# Usage:
#   ./install.sh            # dry-run (stow -n), shows what would happen
#   ./install.sh --apply    # actually create the symlinks

set -euo pipefail
cd "$(dirname "$0")"

PACKAGES=(shell alacritty theming cosmic)

# qt5ct/qt6ct need an absolute path to the color scheme file; it can't be
# expressed relative to $HOME in their config format, so the repo carries a
# placeholder that gets resolved to the real $HOME here. This edits the repo
# files themselves (not the $HOME symlink) so the stow symlinks stay intact.
resolve_placeholders() {
    local f
    for f in theming/.config/qt5ct/qt5ct.conf theming/.config/qt6ct/qt6ct.conf; do
        sed -i "s|__DOTFILES_HOME__|$HOME|g" "$f"
    done
}

stow_dotfiles() {
    local mode="$1"
    if ! command -v stow >/dev/null; then
        echo "GNU Stow is not installed. Install it first: sudo pacman -S stow" >&2
        exit 1
    fi
    if [ "$mode" = "apply" ]; then
        stow -v -t "$HOME" "${PACKAGES[@]}"
    else
        echo "Dry-run (no changes). Re-run with --apply to actually create symlinks."
        stow -n -v -t "$HOME" "${PACKAGES[@]}"
    fi
}

case "${1:-}" in
    --apply)
        resolve_placeholders
        stow_dotfiles apply
        ;;
    *)
        stow_dotfiles dry-run
        ;;
esac
