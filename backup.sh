#!/bin/bash

# my-shell-env Backup Script
# This script gathers your current terminal configuration into this directory.

# Get the directory where this script is located
REPO_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

echo "🚀 Starting Backup to $REPO_DIR..."

# 1. Backup .zshrc
if [ -f "$HOME/.zshrc" ]; then
    echo "📦 Copying .zshrc..."
    cp "$HOME/.zshrc" "$REPO_DIR/.zshrc"
else
    echo "⚠️  .zshrc not found!"
fi

# 2. Backup .p10k.zsh
if [ -f "$HOME/.p10k.zsh" ]; then
    echo "📦 Copying .p10k.zsh..."
    cp "$HOME/.p10k.zsh" "$REPO_DIR/.p10k.zsh"
else
    echo "⚠️  .p10k.zsh not found!"
fi

# 3. Backup iTerm2 Settings
# We export the current preferences to a plist file in this directory
echo "📦 Exporting iTerm2 preferences..."
cp "$HOME/Library/Preferences/com.googlecode.iterm2.plist" "$REPO_DIR/com.googlecode.iterm2.plist"

# Convert binary plist to xml for better git diffs (optional but recommended)
plutil -convert xml1 "$REPO_DIR/com.googlecode.iterm2.plist"

echo "✅ Backup complete!"
echo "You can now commit and push changes to your git repository."

