# dotfiles

Symlink-based dotfiles repo. `~/dotfiles/config/` mirrors `~/.config/`. `install.sh` creates
symlinks from `~/.config/X` → `~/dotfiles/config/X` for all entries, bootstraps TPM, and
scaffolds `~/.config/fabric/.env` from `.env.example`.

## Key files

- `install.sh` — symlinks config, bootstraps TPM, scaffolds `fabric/.env`
- `.gitignore` — excludes `config/fabric/.env` (live tokens) and `config/tmux/plugins/` (TPM-managed)
- `config/fabric/.env.example` — template for fabric tokens; fill in and save as `~/.config/fabric/.env`

## New machine setup

If this is a fresh macOS machine, execute the following steps in order.

### 1. Homebrew

Check whether Homebrew is installed:

```bash
which brew
```

If not found, install it:

```bash
/bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
```

### 2. Formulae

```bash
brew install aerc atuin bat fabric-ai fd fzf gh lazygit neovim nushell pnpm ripgrep starship tmux tree-sitter-cli w3m wget
```

### 3. Font

```bash
brew install --cask font-jetbrains-mono-nerd-font
```

### 4. Ghostty

Check whether Ghostty is installed:

```bash
ls /Applications/Ghostty.app 2>/dev/null && echo "installed" || echo "not found"
```

If not found, print a reminder — Ghostty is a native macOS app and cannot be installed
automatically. The user must download it from https://ghostty.org/download.

### 5. Symlinks

Run `install.sh` from the repo root:

```bash
./install.sh
```

This symlinks all `config/` dirs and standalone files into `~/.config/`, clones TPM into
`config/tmux/plugins/tpm`, and copies `.env.example` to `~/.config/fabric/.env` if no
`.env` exists yet.

### 6. Done — post-install checklist

Print this checklist when setup is complete:

- Fill in `~/.config/fabric/.env` with your tokens (see `config/fabric/.env.example` for variable names)
- Open tmux and press `prefix + I` to install plugins via TPM
- Download Ghostty from https://ghostty.org/download if not already installed
