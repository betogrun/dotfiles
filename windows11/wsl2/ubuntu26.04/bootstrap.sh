#!/bin/bash
set -euo pipefail

echo "  _          _                               "
echo " | |        | |                              "
echo " | |__   ___| |_ ___   __ _ _ __ _   _ _ __  "
echo " | '_ \\ / _ \\ __/ _ \\ / _\` | '__| | | | '_ \\ "
echo " | |_) |  __/ || (_) | (_| | |  | |_| | | | |"
echo " |_.__/ \\___|\\__\\___/ \\__, |_|   \\__,_|_| |_|"
echo "                       __/ |                 "
echo "                      |___/                  "
echo " "

echo "#-------------------------------------------#"
echo "# Running dotfiles bootstrap script for WSL2 Ubuntu 26.04"
echo "#-------------------------------------------#"

dotfiles_path="$HOME/dotfiles/windows11/wsl2/ubuntu26.04"

# Symlinks a file or folder of the repo into $HOME, so changes made on the machine land in the repo.
# A real file or folder already in the way is kept as a backup.
link() {
    local target="$HOME/$1"
    mkdir -p "$(dirname "$target")"
    if [ -e "$target" ] && [ ! -L "$target" ]; then
        mv "$target" "$target.backup.$(date +%Y%m%d-%H%M%S)"
    fi
    ln -sfn "$dotfiles_path/$1" "$target"
}

clone_if_missing() {
    [ -d "$2" ] || git clone --depth=1 "$1" "$2"
}

echo "Updating packages..."
sudo apt update
sudo apt upgrade -y

echo "Installing packages..."
sudo apt install -y \
    curl \
    httpie \
    neovim \
    git \
    gnupg \
    zsh \
    gh \
    tmux \
    build-essential \
    unzip \
    jq \
    ripgrep \
    fd-find \
    fzf

echo "Installing the Google Cloud CLI..."
curl -fsSL https://packages.cloud.google.com/apt/doc/apt-key.gpg | sudo gpg --dearmor --yes -o /usr/share/keyrings/cloud.google.gpg
echo "deb [signed-by=/usr/share/keyrings/cloud.google.gpg] https://packages.cloud.google.com/apt cloud-sdk main" |
    sudo tee /etc/apt/sources.list.d/google-cloud-sdk.list > /dev/null
sudo apt update
sudo apt install -y google-cloud-cli google-cloud-cli-gke-gcloud-auth-plugin

echo "Setting up dotfiles..."
[ -d ~/dotfiles ] || git clone https://github.com/betogrun/dotfiles ~/dotfiles

echo "Linking dotfiles..."
link .gitconfig
link .gitignore_global
link .git_template
link .zshrc
link .p10k.zsh
link .tmux.conf
link .config/nvim
link .config/mise/config.toml

echo "Installing mise and its tools (codex, devspace, kubectl, lazygit, node)..."
[ -x ~/.local/bin/mise ] || curl -fsSL https://mise.run | sh
~/.local/bin/mise install

echo "Installing Claude Code..."
[ -x ~/.local/bin/claude ] || curl -fsSL https://claude.ai/install.sh | bash

echo "Setting Zsh as the default shell..."
if [ "${SHELL:-}" != "$(command -v zsh)" ]; then
    sudo chsh -s "$(command -v zsh)" "$USER"
fi

echo "Setting up Oh My Zsh..."
if [ ! -d ~/.oh-my-zsh ]; then
    # KEEP_ZSHRC keeps the linked ~/.zshrc instead of writing the Oh My Zsh template over it
    RUNZSH=no KEEP_ZSHRC=yes sh -c "$(curl -fsSL https://raw.githubusercontent.com/ohmyzsh/ohmyzsh/master/tools/install.sh)" "" --unattended
fi
ZSH_CUSTOM=${ZSH_CUSTOM:-$HOME/.oh-my-zsh/custom}
clone_if_missing https://github.com/zsh-users/zsh-syntax-highlighting.git "$ZSH_CUSTOM/plugins/zsh-syntax-highlighting"
clone_if_missing https://github.com/zsh-users/zsh-autosuggestions "$ZSH_CUSTOM/plugins/zsh-autosuggestions"
clone_if_missing https://github.com/romkatv/powerlevel10k.git ~/powerlevel10k

echo "Setting up Tmux plugins..."
clone_if_missing https://github.com/tmux-plugins/tpm ~/.tmux/plugins/tpm
~/.tmux/plugins/tpm/bin/install_plugins
~/.tmux/plugins/tpm/bin/update_plugins all

echo ""
echo "Installation completed! Here are the next steps:"
echo "1. Restart your terminal or run: exec zsh"
echo "2. Log in to GitHub and let git use that login: gh auth login && gh auth setup-git"
echo "3. Log in to Google Cloud: gcloud auth login"
echo "4. In Docker Desktop, turn on the WSL integration for this distro (Settings > Resources > WSL integration)"
echo "5. Put settings for this machine only (work config, secrets loading) in ~/.zshrc.local, it is never committed"
echo "6. Install a Nerd Fonts v3 font for the Neovim icons (see the README); plugins install on the first nvim start"
