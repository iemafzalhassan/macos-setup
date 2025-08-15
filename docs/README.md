# macOS Dev Environment (Open Source Friendly)

Beginner‑friendly guide to replicate this setup: iTerm2 + Zsh + LazyVim.

## 1) Install tools

```bash
cd ~/macos-setup/scripts
./bootstrap.sh
```

## 2) iTerm2 setup

See `iterm2.md` for screenshots and exact settings (font, transparency, colorscheme import).

## 3) Zsh setup

Copy `zsh/.zshrc.example` to `~/.zshrc` and open a new terminal. Sections are commented for quick edits.

## 4) LazyVim/Neovim

Copy `neovim/nvim` to `~/.config/nvim`:

```bash
rsync -a --delete ~/macos-setup/neovim/nvim/ ~/.config/nvim/
```
Open Neovim and sync:

```vim
:Lazy sync
```

## 5) Providers (optional)

- Python: `python3 -m venv ~/.neovim-python && ~/.neovim-python/bin/pip install pynvim`
- Node: `npm i -g neovim`
- Ruby: `gem install neovim`

## 6) Quick test

- `eza -la` shows icons
- `nvim` opens with Dracula + transparency
- `:checkhealth` is green

Contributions welcome! See `CONTRIBUTING.md`.
