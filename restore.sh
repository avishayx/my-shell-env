#!/bin/bash

# my-shell-env Restore Script
# This script sets up your terminal environment on a new machine.

REPO_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
ZSH_CUSTOM="${ZSH_CUSTOM:-$HOME/.oh-my-zsh/custom}"

echo "🚀 Starting Restoration Process..."

# 1. Check/Install Oh My Zsh
if [ ! -d "$HOME/.oh-my-zsh" ]; then
  echo "🛠  Installing Oh My Zsh..."
  sh -c "$(curl -fsSL https://raw.githubusercontent.com/ohmyzsh/ohmyzsh/master/tools/install.sh)" "" --unattended
else
  echo "✅ Oh My Zsh already installed."
fi

# 2. Install Powerlevel10k Theme
if [ ! -d "$ZSH_CUSTOM/themes/powerlevel10k" ]; then
  echo "🎨 Installing Powerlevel10k..."
  git clone --depth=1 https://github.com/romkatv/powerlevel10k.git "$ZSH_CUSTOM/themes/powerlevel10k"
else
  echo "✅ Powerlevel10k already installed."
fi

# 3. Install Plugins
echo "🔌 Installing Plugins..."

# zsh-autosuggestions
if [ ! -d "$ZSH_CUSTOM/plugins/zsh-autosuggestions" ]; then
  git clone https://github.com/zsh-users/zsh-autosuggestions "$ZSH_CUSTOM/plugins/zsh-autosuggestions"
fi

# zsh-syntax-highlighting
if [ ! -d "$ZSH_CUSTOM/plugins/zsh-syntax-highlighting" ]; then
  git clone https://github.com/zsh-users/zsh-syntax-highlighting.git "$ZSH_CUSTOM/plugins/zsh-syntax-highlighting"
fi

# 4. Restore Config Files
echo "📂 Restoring Dotfiles..."

# Backup existing files just in case
TIMESTAMP=$(date +%Y%m%d_%H%M%S)
if [ -f "$HOME/.zshrc" ]; then
    echo "   Backing up existing .zshrc to .zshrc.backup_$TIMESTAMP"
    mv "$HOME/.zshrc" "$HOME/.zshrc.backup_$TIMESTAMP"
fi
if [ -f "$HOME/.p10k.zsh" ]; then
    echo "   Backing up existing .p10k.zsh to .p10k.zsh.backup_$TIMESTAMP"
    mv "$HOME/.p10k.zsh" "$HOME/.p10k.zsh.backup_$TIMESTAMP"
fi

# Copy files from repo
cp "$REPO_DIR/.zshrc" "$HOME/.zshrc"
cp "$REPO_DIR/.p10k.zsh" "$HOME/.p10k.zsh"

# 5. Restore iTerm2 Settings
echo "🖥  Restoring iTerm2 Settings..."
# Import the settings properly into the macOS defaults system
defaults delete com.googlecode.iterm2 2>/dev/null  # Clear existing to avoid merge conflicts
defaults import com.googlecode.iterm2 "$REPO_DIR/com.googlecode.iterm2.plist"

echo "✅ Restoration Complete!"
echo "--------------------------------------------------------"
echo "🎉 Next Steps:"
echo "1. Restart iTerm2 completely."
echo "2. If fonts look weird, run 'p10k configure' or install MesloLGS NF fonts manually."
echo "3. Enjoy your setup!"

