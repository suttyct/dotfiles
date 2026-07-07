# dotfiles

My personal dev environment config — ghostty, tmux, neovim, and everything else under `~/.config/`.

## What's included

- **ghostty** — terminal emulator config and shaders
- **tmux** — config, plugins (managed by TPM), cheatsheets
- **neovim** — LazyVim-based config
- **nushell** — shell config
- **starship** — prompt config
- **atuin** — shell history config
- **gh** — GitHub CLI config
- **git** — git config
- **fabric** — AI tool config (tokens not included — see below)
- Everything else under `~/.config/`

## New machine setup

```bash
git clone https://github.com/craigsutton/dotfiles.git ~/dotfiles
cd ~/dotfiles
./install.sh
```

Then:

1. Fill in `~/.config/fabric/.env` with your tokens (use `.env.example` as a reference)
2. Open tmux and press `prefix + I` to install plugins

## What's not included

- `config/fabric/.env` — contains live API tokens, gitignored. Copy `.env.example` and fill in your values.
- `config/tmux/plugins/` — managed by [TPM](https://github.com/tmux-plugins/tpm), installed on first tmux launch.
