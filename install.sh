#!/usr/bin/env bash

# Oh My Bash Installer Menu
# Ubuntu Server focused
# Safe-ish setup for Git-heavy workflow

set -e

clear

echo "======================================"
echo "      Oh My Bash Setup Utility"
echo "======================================"
echo ""
echo "1) Install Oh My Bash only"
echo "2) Install Oh My Bash + tools"
echo "3) Install full setup + aliases"
echo "4) Change theme"
echo "5) Exit"
echo ""

read -rp "Select option: " OPTION

install_omb() {
    echo ""
    echo "[*] Installing dependencies..."
    sudo apt update
    sudo apt install -y curl git bash-completion

    echo ""
    echo "[*] Installing Oh My Bash..."
    bash -c "$(curl -fsSL https://raw.githubusercontent.com/ohmybash/oh-my-bash/master/tools/install.sh)"
}

install_tools() {
    echo ""
    echo "[*] Installing terminal tools..."

    sudo apt install -y \
        eza \
        bat \
        fzf \
        btop \
        tig
}

install_aliases() {

    BASHRC="$HOME/.bashrc"

    echo ""
    echo "[*] Adding aliases to $BASHRC"

    cat << 'EOF' >> "$BASHRC"

# Better CLI tools
alias ls='eza --icons'
alias ll='eza -lah --icons'
alias la='eza -a --icons'

# Better cat
alias cat='batcat'

# Git shortcuts
alias gs='git status'
alias ga='git add'
alias gc='git commit'
alias gp='git push'
alias gl='git log --oneline --graph --decorate --all'

# Docker
alias dps='docker ps'
alias dlog='docker logs'

EOF

    echo "[+] Aliases added"
}

change_theme() {

    BASHRC="$HOME/.bashrc"

    echo ""
    echo "Available themes:"
    echo ""
    echo "1) powerline"
    echo "2) agnoster"
    echo "3) minimal"
    echo "4) powerline-icon"
    echo "5) powerline-multiline"
    echo "6) powerline-light"
    echo "7) powerline-plain"
    echo "8) powerline-wizard"
    echo "9) modern"
    echo "10) modern-t"
    echo "11) powerbash10k"
    echo "12) robbyrussell"
    echo "13) font"
    echo "14) lambda"
    echo "15) pure"
    echo ""

    read -rp "Choose theme: " THEME_OPTION

    case $THEME_OPTION in
        1) THEME="powerline" ;;
        2) THEME="agnoster" ;;
        3) THEME="minimal" ;;
        4) THEME="powerline-icon" ;;
        5) THEME="powerline-multiline" ;;
        6) THEME="powerline-light" ;;
        7) THEME="powerline-plain" ;;
        8) THEME="powerline-wizard" ;;
        9) THEME="modern" ;;
        10) THEME="modern-t" ;;
        11) THEME="powerbash10k" ;;
        12) THEME="robbyrussell" ;;
        13) THEME="font" ;;
        14) THEME="lambda" ;;
        15) THEME="pure" ;;
        *)
            echo "Invalid option"
            exit 1
            ;;
    esac

    sed -i "s/^OSH_THEME=.*/OSH_THEME=\"$THEME\"/" "$BASHRC"

    echo ""
    echo "[+] Theme changed to: $THEME"
}

case $OPTION in

    1)
        install_omb
        ;;

    2)
        install_omb
        install_tools
        ;;

    3)
        install_omb
        install_tools
        install_aliases
        change_theme
        ;;

    4)
        change_theme
        ;;

    5)
        exit 0
        ;;

    *)
        echo "Invalid option"
        exit 1
        ;;

esac

echo ""
echo "======================================"
echo " Done"
echo "======================================"
echo ""
echo "Run:"
echo ""
echo "source ~/.bashrc"
echo ""
echo "Then try:"
echo ""
echo "gl"
echo "tig"
echo "gs"
echo ""