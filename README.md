# LazyVim

Server profile for my LazyVim config. It keeps the editing plugins and
keybindings without installing language servers, debuggers, formatters, or
linters.

## WARNING

Backup your existing Neovim config first if your have one already.

```bash
# required
mv ~/.config/nvim{,.bak}

# optional but recommended
mv ~/.local/share/nvim{,.bak}
mv ~/.local/state/nvim{,.bak}
mv ~/.cache/nvim{,.bak}
```

## Installation

On Raspberry Pi OS or Debian, install the supporting packages:

```bash
sudo apt install git stow curl ca-certificates ripgrep fd-find unzip
```

Use Neovim 0.12 or newer. Check `apt-cache policy neovim` before using the
distribution package. If it is too old, use the official `nvim-linux-arm64`
release on 64-bit Raspberry Pi OS. Install Tree-sitter CLI 0.26.1+ and a C
compiler only if you want the additional syntax parsers; the profile skips
automatic parser installation when either tool is missing.

Clone over HTTPS and stow from the checkout:

```bash
git clone --branch server-use --single-branch https://github.com/DarrenVictoriano/lazyvim.git "$HOME/lazyvim"
cd "$HOME/lazyvim"
stow --no-folding --ignore='^README\.md$' -t "$HOME" .
nvim
```
