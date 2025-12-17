# my-shell-env 🚀

Your complete terminal environment (iTerm2 + Zsh + Powerlevel10k) in a box.

## What's Included
- **iTerm2 Configuration**: Colors, fonts, profiles, and keybindings.
- **Shell**: Zsh with Oh My Zsh.
- **Theme**: Powerlevel10k configuration (`.p10k.zsh`).
- **Plugins**: 
  - `zsh-autosuggestions`
  - `zsh-syntax-highlighting`
- **Config**: Your custom `.zshrc`.

---

## 💾 How to Backup (Current Machine)

Run this whenever you make changes to your setup that you want to save.

1. Open a terminal in this directory.
2. Run the backup script:
   ```bash
   chmod +x backup.sh
   ./backup.sh
   ```
3. Push changes to git:
   ```bash
   git add .
   git commit -m "Update terminal config"
   git push
   ```

---

## ♻️ How to Restore (New Machine)

### Prerequisites
1. **Install iTerm2**: [Download here](https://iterm2.com/).
2. **Install Git**: Usually pre-installed. If not, run `xcode-select --install` in any terminal.

### Installation

1. Clone this repository:
   ```bash
   git clone <YOUR_REPO_URL> ~/my-shell-env
   cd ~/my-shell-env
   ```

2. Run the restore script:
   ```bash
   chmod +x restore.sh
   ./restore.sh
   ```

3. **Restart iTerm2 completely**.

### Post-Install Checks
- **Shell**: If your shell isn't Zsh, run `chsh -s $(which zsh)` and restart.
- **Fonts**: If you see question marks `?` or weird boxes:
  1. Open iTerm2 Settings (`Cmd` + `,`).
  2. Go to **Profiles** > **Text**.
  3. Ensure the font is set to **MesloLGS NF**.
  4. If you don't have it, [download and install these 4 fonts](https://github.com/romkatv/powerlevel10k#manual-font-installation).

---

## 📂 File Structure
- `backup.sh`: Copies system config files TO this repo.
- `restore.sh`: Installs tools and copies config files FROM this repo TO the system.
- `.zshrc`: Your shell configuration.
- `.p10k.zsh`: Your theme configuration.
- `com.googlecode.iterm2.plist`: Your iTerm2 preferences.

## ⚠️ Note
The restore script will automatically backup your existing `.zshrc` and `.p10k.zsh` to files like `.zshrc.backup_2023...` so you don't lose anything.
