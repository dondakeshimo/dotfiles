#!/bin/bash

set -e

REPO=$HOME/src/github.com/dondakeshimo/dotfiles


: "Check os" && {
    if [ ! -f /etc/os-release ] || ! grep -q '^ID=manjaro$' /etc/os-release; then
        echo "This computer is not Manjaro Linux"
        exit 1
    fi
}


: "Install packages" && {
    # CLI counterparts of the Brewfile. GUI apps are not installed because this is for a server.
    # dprint is not in the official repositories, so mise installs it.
    PACKAGES=(
        base-devel # make and C compiler to build Neovim plugins
        curl
        fzf
        ghq
        git
        github-cli
        jq
        mise
        neovim
        ripgrep
        sheldon
        terraform
        tmux
        tree-sitter
        tree-sitter-cli
        zsh
    )
    # Upgrade the whole system together, since partial upgrades are not supported.
    # https://wiki.archlinux.org/title/System_maintenance#Partial_upgrades_are_unsupported
    PACMAN_OPTS=(--needed)
    # Nobody can answer the prompts in CI.
    if [ -n "$CI" ]; then
        PACMAN_OPTS+=(--noconfirm)
    fi
    sudo pacman -Syu "${PACMAN_OPTS[@]}" "${PACKAGES[@]}"
}


: "Clone dotfiles repository" && {
    if [ -d "$REPO" ]; then
        echo "Repository is already cloned"
    elif [ -n "$GITHUB_REPOSITORY" ] && [ -n "$GITHUB_REF" ]; then
        # In GitHub Actions, clone the ref under test instead of the default branch.
        git clone "https://github.com/$GITHUB_REPOSITORY.git" "$REPO"
        git -C "$REPO" fetch origin "$GITHUB_REF"
        git -C "$REPO" checkout --detach FETCH_HEAD
    else
        git clone https://github.com/dondakeshimo/dotfiles.git "$REPO"
    fi
}


: "Deploy dotfiles" && {
    "$REPO/setup/deployer/symlink.sh" all
}


: "Install mise tools" && {
    mise install
}


: "Install rustup" && {
    if [ -x "$HOME/.cargo/bin/rustup" ]; then
        echo "rustup is already installed"
    else
        curl --proto '=https' --tlsv1.2 -sSf https://sh.rustup.rs | sh -s -- -y --no-modify-path
    fi
    # cargo is only available after a toolchain is installed.
    export PATH="$HOME/.cargo/bin:$PATH"
    rustup default stable
}


: "Change login shell to zsh" && {
    if [[ "$(getent passwd "$(id -un)" | cut -d: -f7)" == */zsh ]]; then
        echo "Login shell is already zsh"
    else
        sudo chsh -s /usr/bin/zsh "$(id -un)"
    fi
}


: "Echo success messages" && {
    echo
    echo "Setup is success!!"
}
