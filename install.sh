#!/usr/bin/env bash

# Oh My Bash Installer Menu
# Ubuntu Server focused
# Safe-ish setup for Git-heavy workflow
# Idempotent - safe to run multiple times

set -e

# ---------------------------------------------------------------
# Detect the real target user (works with sudo or direct login)
# ---------------------------------------------------------------
detect_target_user() {
    TARGET_USER="${SUDO_USER:-$(id -un)}"
    TARGET_HOME="$(getent passwd "$TARGET_USER" | cut -d: -f6)"

    if [[ -z "$TARGET_HOME" ]]; then
        echo "[!] Could not determine home directory for user: $TARGET_USER"
        exit 1
    fi

    export USER="$TARGET_USER"
    export HOME="$TARGET_HOME"

    echo "[*] Target user : $TARGET_USER"
    echo "[*] Home        : $TARGET_HOME"
}

# ---------------------------------------------------------------
# Check if Oh My Bash is already installed
# ---------------------------------------------------------------
is_omb_installed() {
    local omb_dir="$HOME/.oh-my-bash"
    if [[ -d "$omb_dir" && -f "$omb_dir/oh-my-bash.sh" ]]; then
        return 0
    fi
    return 1
}

# ---------------------------------------------------------------
# Ensure a line exists in a file (idempotent append)
# ---------------------------------------------------------------
ensure_line() {
    local line="$1"
    local file="$2"
    grep -qF "$line" "$file" 2>/dev/null || echo "$line" >> "$file"
}

# ---------------------------------------------------------------
# Install Oh My Bash
# ---------------------------------------------------------------
install_omb() {
    detect_target_user

    echo ""
    echo "[*] Installing dependencies..."
    sudo apt update
    sudo apt install -y curl git bash-completion

    if is_omb_installed; then
        echo ""
        echo "[*] Oh My Bash is already installed at $HOME/.oh-my-bash"
        echo "[*] Skipping installation."
        return
    fi

    echo ""
    echo "[*] Installing Oh My Bash for $TARGET_USER..."
    # Export HOME so the official install script clones to the correct location
    # regardless of any inherited environment variables
    bash -c "
export HOME='$TARGET_HOME'
export USER='$TARGET_USER'
$(curl -fsSL https://raw.githubusercontent.com/ohmybash/oh-my-bash/master/tools/install.sh)
"
}

# ---------------------------------------------------------------
# Install terminal tools (idempotent - apt handles this)
# ---------------------------------------------------------------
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

# ---------------------------------------------------------------
# Install aliases (idempotent - won't duplicate)
# ---------------------------------------------------------------
install_aliases() {
    detect_target_user

    BASHRC="$HOME/.bashrc"

    echo ""
    echo "[*] Adding aliases to $BASHRC (if not already present)"

    # Each alias block is guarded so repeated runs don't duplicate
    ensure_line "" "$BASHRC"
    ensure_line "# Better CLI tools" "$BASHRC"
    ensure_line "alias ls='eza --icons'" "$BASHRC"
    ensure_line "alias ll='eza -lah --icons'" "$BASHRC"
    ensure_line "alias la='eza -a --icons'" "$BASHRC"

    ensure_line "" "$BASHRC"
    ensure_line "# Better cat" "$BASHRC"
    ensure_line "alias cat='batcat'" "$BASHRC"

    ensure_line "" "$BASHRC"
    ensure_line "# Git shortcuts" "$BASHRC"
    ensure_line "alias gs='git status'" "$BASHRC"
    ensure_line "alias ga='git add'" "$BASHRC"
    ensure_line "alias gc='git commit'" "$BASHRC"
    ensure_line "alias gp='git push'" "$BASHRC"
    ensure_line "alias gl='git log --oneline --graph --decorate --all'" "$BASHRC"

    ensure_line "" "$BASHRC"
    ensure_line "# Docker" "$BASHRC"
    ensure_line "alias dps='docker ps'" "$BASHRC"
    ensure_line "alias dlog='docker logs'" "$BASHRC"

    echo "[+] Aliases verified (no duplicates)"
}

# ---------------------------------------------------------------
# Change Oh My Bash theme
# ---------------------------------------------------------------
change_theme() {
    detect_target_user

    BASHRC="$HOME/.bashrc"

    echo ""
    echo "Available themes:"
    echo ""
    echo "1) powerline"
    echo "2) agnoster"
    echo "3) minimal"
    echo ""

    read -rp "Choose theme: " THEME_OPTION

    case $THEME_OPTION in
        1)
            THEME="powerline"
            ;;
        2)
            THEME="agnoster"
            ;;
        3)
            THEME="minimal"
            ;;
        *)
            echo "Invalid option"
            exit 1
            ;;
    esac

    echo ""
    echo "[*] Setting theme to: $THEME"

    if grep -q "OSH_THEME=" "$BASHRC"; then
        sed -i "s/^OSH_THEME=.*/OSH_THEME=\"$THEME\"/" "$BASHRC"
    else
        echo "OSH_THEME=\"$THEME\"" >> "$BASHRC"
    fi

    echo "[+] Theme changed to: $THEME"
}

# ---------------------------------------------------------------
# Main menu
# ---------------------------------------------------------------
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