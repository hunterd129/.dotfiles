#!/usr/bin/bash

set -euo pipefail

printf "\033[0;34m==> Beginning post-install script...\033[0m\n"
printf "\n"

# Needless countdown to "enhance" the experience
for i in 3 2 1; do
    printf "\033[0;34m==> Starting in %d seconds... (^C to abort)\r\033[0m" "$i"
    sleep 1
done

clear

printf "\033[0;34m==> Installing basic packages...\033[0m\n"

# neovim, langs, LSPs, Fonts, Shell, and Dotfile management
sudo pacman -S --noconfirm --needed \
    neovim \
    shellcheck \
    shfmt \
    rustup \
    rust-analyzer \
    go \
    gopls \
    zig \
    zls \
    yazi \
    age \
    resvg \
    markdown-oxide \
    ttc-iosevka-aile \
    ttc-iosevka-etoile \
    ttf-iosevka-nerd \
    ttc-iosevka-ss08 \
    ghostty \
    eza \
    ripgrep \
    fd \
    bat \
    zoxide \
    fzf \
    starship \
    fastfetch \
    steam \
    protontricks \
    gamescope \
    gamemode \
    btop \
    gnome-font-viewer \
    bazaar \
    resources \
    git \
    stow

# Git projects
git clone https://github.com/hunterd129/upgrade_notify ~/Projects/upgradeNotify
git clone https://github.com/hunterd129/wallpaper_shuffler_rs ~/Projects/wall_shuff
git clone https://github.com/hunterd129/batch_renamer ~/Projects/batch_renamer

# Dotfiles
printf "\033[0;34m==> Stowing configs...\033[0m\n"

stow bash
stow fastfetch
stow ghostty
stow nvim
stow starship

sleep 1

printf "\033[0;32m==> Post-install complete.\033[0m\n"
