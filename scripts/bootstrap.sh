#!/usr/bin/env bash
set -euo pipefail

# macOS developer environment bootstrap
# - Installs Homebrew + core CLI tools
# - Sets up Nerd Fonts
# - Installs Neovim + LazyVim prerequisites
# - Installs terminal UX tools (eza, bat, rg, fd, fzf, zoxide, lsd)
# - Installs developer helpers (lazygit, lazydocker, git-delta, difftastic)

command -v brew >/dev/null 2>&1 || /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"

brew update
brew install \
  neovim ripgrep fd fzf zoxide eza lsd bat tree \
  lazygit lazydocker git-delta difftastic \
  python node ruby \
  cmatrix cowsay fortune figlet lolcat htop tldr pv

brew tap homebrew/cask-fonts
brew install --cask font-hack-nerd-font font-fira-code-nerd-font

# fzf keybindings
"$(brew --prefix)"/opt/fzf/install --key-bindings --completion --no-update-rc --no-bash --no-fish --no-zsh || true

printf "\nBootstrap complete. See docs/ for next steps.\n"
