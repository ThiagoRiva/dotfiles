#!/bin/bash

# Dotfiles installation script
# This script creates symlinks from the home directory to the dotfiles repository

set -e

DOTFILES_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
BACKUP_DIR="$HOME/.dotfiles_backup/$(date +%Y%m%d_%H%M%S)"

echo "🔧 Installing dotfiles from $DOTFILES_DIR"

# Files to symlink (source -> target)
declare -A FILES=(
    ["bashrc"]="$HOME/.bashrc"
    ["profile"]="$HOME/.profile"
)

# Config files to symlink
declare -A CONFIG_FILES=(
    [".config/starship.toml"]="$HOME/.config/starship.toml"
)

backup_file() {
    local file="$1"
    if [ -e "$file" ] && [ ! -L "$file" ]; then
        mkdir -p "$BACKUP_DIR"
        echo "📦 Backing up $file to $BACKUP_DIR/"
        cp "$file" "$BACKUP_DIR/"
    fi
}

create_symlink() {
    local source="$1"
    local target="$2"
    
    if [ -L "$target" ]; then
        echo "🔄 Removing existing symlink: $target"
        rm "$target"
    elif [ -e "$target" ]; then
        backup_file "$target"
        rm "$target"
    fi
    
    # Ensure parent directory exists
    mkdir -p "$(dirname "$target")"
    
    echo "🔗 Creating symlink: $target -> $source"
    ln -s "$source" "$target"
}

# Install home directory dotfiles
for file in "${!FILES[@]}"; do
    source_file="$DOTFILES_DIR/$file"
    target_file="${FILES[$file]}"
    
    if [ -f "$source_file" ]; then
        create_symlink "$source_file" "$target_file"
    else
        echo "⚠️  Source file not found: $source_file"
    fi
done

# Install config files
for file in "${!CONFIG_FILES[@]}"; do
    source_file="$DOTFILES_DIR/$file"
    target_file="${CONFIG_FILES[$file]}"
    
    if [ -f "$source_file" ]; then
        create_symlink "$source_file" "$target_file"
    else
        echo "⚠️  Source file not found: $source_file"
    fi
done

echo ""
echo "✅ Dotfiles installation complete!"
echo ""
echo "📝 Notes:"
echo "   - Backups saved to: $BACKUP_DIR (if any files were backed up)"
echo "   - Restart your shell or run 'source ~/.bashrc' to apply changes"
