#!/usr/bin/env bash

# Ubuntu terminal setup for:
# - Oh My Bash
# - Nerd Font
# - tmux
# - better shell experience
# - docker tools

set -e

echo "[+] Updating system..."
sudo apt update

echo "[+] Installing packages..."
sudo apt install -y \
  curl \
  git \
  wget \
  unzip \
  tmux \
  bash-completion \
  fonts-powerline

echo "[+] Installing Oh My Bash..."

if [ ! -d "$HOME/.oh-my-bash" ]; then
  bash -c "$(curl -fsSL https://raw.githubusercontent.com/ohmybash/oh-my-bash/master/tools/install.sh)"
else
  echo "[*] Oh My Bash already installed"
fi

echo "[+] Installing Nerd Font..."

mkdir -p ~/.local/share/fonts
cd ~/.local/share/fonts

wget -O "MesloLGS NF Regular.ttf" \
https://github.com/ryanoasis/nerd-fonts/raw/master/patched-fonts/Meslo/L/Regular/MesloLGSNerdFont-Regular.ttf

wget -O "MesloLGS NF Bold.ttf" \
https://github.com/ryanoasis/nerd-fonts/raw/master/patched-fonts/Meslo/L/Bold/MesloLGSNerdFont-Bold.ttf

fc-cache -fv

echo "[+] Configuring tmux..."

cat > ~/.tmux.conf << 'EOF'
# mouse support
set -g mouse on

# better scroll
set -g history-limit 100000

# split shortcuts
bind | split-window -h
bind - split-window -v

# reload config
bind r source-file ~/.tmux.conf \; display "tmux reloaded"

# colors
set -g default-terminal "screen-256color"

# easier navigation
setw -g mode-keys vi
EOF

echo "[+] Configuring Oh My Bash theme..."

sed -i 's/^OSH_THEME=.*/OSH_THEME="powerline"/' ~/.bashrc || true

echo "" >> ~/.bashrc
echo "# custom aliases" >> ~/.bashrc
echo "alias ll='ls -lah'" >> ~/.bashrc
echo "alias gs='git status'" >> ~/.bashrc
echo "alias dc='docker compose'" >> ~/.bashrc
echo "alias dps='docker ps'" >> ~/.bashrc

echo "[+] Reloading tmux config..."
tmux source-file ~/.tmux.conf 2>/dev/null || true

echo
echo "[+] Done."
echo
echo "[!] IMPORTANT"
echo "Set your terminal font to:"
echo
echo "MesloLGS NF"
echo
echo "Recommended terminals:"
echo "- iTerm2"
echo "- Ghostty"
echo "- Warp"
echo "- WezTerm"
echo
echo "Then restart terminal."
